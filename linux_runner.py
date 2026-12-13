"""Linux lab only. Run in a disposable RAM-capped VM with no NIC."""
import json, os, resource, selectors, shutil, signal, subprocess, time
from pathlib import Path

ROOT = Path(__file__).resolve().parent
class Reject(ValueError):
    pass

def limits():
    resource.setrlimit(resource.RLIMIT_CORE, (0, 0))
    resource.setrlimit(resource.RLIMIT_CPU, (110, 111))
    resource.setrlimit(resource.RLIMIT_NOFILE, (128, 128))

def run(src, seconds=135):
    if not 0 < len(src) <= 65536:
        raise Reject("source quota")
    src.decode("utf8")
    start = time.monotonic()
    flags = "--no-config --no-prompt --no-remote --no-npm --no-lock --deny-read --deny-write --deny-net --deny-run --deny-env --deny-sys --deny-ffi --deny-import"
    cmd = [shutil.which("deno"), "run", *flags.split(), "--v8-flags=--max-old-space-size=256", str(ROOT/"worker.mjs")]
    env = {"DENO_NO_UPDATE_CHECK":"1", "DENO_NO_PROMPT":"1", "DENO_DIR":str(ROOT/"engine/cache"), "NO_COLOR":"1"}
    payload = memoryview(b"".join((ROOT/"engine"/f).read_bytes() for f in ("lilypond.wasm","runtime.data.bin")) + src)
    with selectors.DefaultSelector() as sel, subprocess.Popen(
            cmd, cwd=ROOT, env=env, stdin=-1, stdout=-1, stderr=-1,
            preexec_fn=limits, start_new_session=True) as p:
        try:
            sel.register(p.stdin, selectors.EVENT_WRITE)
            buffers = {p.stdout:bytearray(), p.stderr:bytearray()}
            for pipe in buffers:
                sel.register(pipe, selectors.EVENT_READ)
            peak = 0
            while sel.get_map() or p.poll() is None:
                left = start + seconds - time.monotonic()
                if left <= 0:
                    raise Reject("deadline")
                try:
                    status = Path(f"/proc/{p.pid}/status").read_text()
                    for line in status.splitlines():
                        if line.startswith("VmHWM:"):
                            peak = max(peak,int(line.split()[1]))
                except ProcessLookupError:
                    pass
                except FileNotFoundError:
                    if p.poll() is None:
                        raise Reject("proc unavailable")
                if peak > 1024**2:
                    raise Reject("memory quota")
                for key, _ in sel.select(min(left,0.1)):
                    pipe = key.fileobj
                    if pipe is p.stdin:
                        try:
                            payload = payload[os.write(key.fd,payload[:4096]):]
                        except BrokenPipeError:
                            payload = payload[:0]
                        if not payload:
                            sel.unregister(pipe)
                            pipe.close()
                    else:
                        block = os.read(key.fd,65536)
                        if not block:
                            sel.unregister(pipe)
                        buffers[pipe].extend(block)
                        if len(buffers[pipe]) > (12<<20 if pipe is p.stdout else 65536):
                            raise Reject("output quota")
            if p.returncode:
                raise Reject("worker failure")
            result = json.loads(buffers[p.stdout])
            result.update(peak_rss_MiB=round(peak/1024,1),job_ms=round((time.monotonic()-start)*1000))
            return result
        finally:
            if p.poll() is None:
                os.killpg(p.pid,signal.SIGKILL)
                p.wait()

