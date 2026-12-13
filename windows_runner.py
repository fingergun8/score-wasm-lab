"""One fixed Deno child per job. Win32 Job Object required, fail closed."""
from pathlib import Path
import os,shutil,subprocess,time,threading,json
import pywintypes, win32job as wj, win32api
ROOT=Path(__file__).resolve().parent
class Reject(ValueError): pass

def run(src,seconds=135):
    if not 0<len(src)<=65536: raise Reject('source quota')
    src.decode('utf8')
    start=time.perf_counter()
    deno=shutil.which('deno.exe')
    flags='--no-config --no-prompt --no-remote --no-npm --no-lock --deny-read --deny-write --deny-net --deny-run --deny-env --deny-sys --deny-ffi --deny-import'
    job=wj.CreateJobObject(None,"")
    kind=wj.JobObjectExtendedLimitInformation
    limits=wj.QueryInformationJobObject(job,kind)
    base=limits['BasicLimitInformation']
    base['LimitFlags']=(wj.JOB_OBJECT_LIMIT_KILL_ON_JOB_CLOSE|wj.JOB_OBJECT_LIMIT_ACTIVE_PROCESS|
                        wj.JOB_OBJECT_LIMIT_JOB_MEMORY|wj.JOB_OBJECT_LIMIT_PROCESS_TIME)
    base['ActiveProcessLimit']=1
    base['PerProcessUserTimeLimit']=110*10**7
    limits['JobMemoryLimit']=1024**3
    wj.SetInformationJobObject(job,kind,limits)
    env={'SystemRoot':os.environ['SystemRoot'],'DENO_NO_UPDATE_CHECK':'1','DENO_NO_PROMPT':'1',
         'DENO_DIR':str(ROOT/'engine'/'cache'),'NO_COLOR':'1'}
    cmd=[deno,'run',*flags.split(),'--v8-flags=--max-old-space-size=256',str(ROOT/'worker.mjs')]
    with subprocess.Popen(cmd,cwd=ROOT,env=env,stdin=-1,stdout=-1,stderr=-1,creationflags=subprocess.CREATE_NO_WINDOW) as p:
        try:
            wj.AssignProcessToJobObject(job,win32api.OpenProcess(0x101,False,p.pid))
            buffers=[bytearray(),bytearray()]
            def read(pipe,b,cap):
                while chunk:=pipe.read(65536):
                    if len(b)+len(chunk)>cap:
                        p.kill()
                        return
                    b.extend(chunk)
            def send():
                try:
                    for name in ('lilypond.wasm','runtime.data.bin'):
                        p.stdin.write((ROOT/'engine'/name).read_bytes())
                    p.stdin.write(src)
                except OSError: pass
                finally:
                    try:p.stdin.close()
                    except OSError:pass
            threads=[threading.Thread(target=send),threading.Thread(target=read,args=(p.stdout,buffers[0],12<<20)),
                     threading.Thread(target=read,args=(p.stderr,buffers[1],65536))]
            for t in threads:t.start()
            try:p.wait(timeout=seconds)
            except subprocess.TimeoutExpired:
                p.kill()
                raise Reject('deadline')
            finally:
                for t in threads:t.join()
            if p.returncode:raise Reject(('worker failure',p.returncode,bytes(buffers[1][-2500:])))
            result=json.loads(buffers[0])
            result['peak_MiB']=round(wj.QueryInformationJobObject(job,kind)['PeakJobMemoryUsed']/2**20,1)
            result['job_ms']=round((time.perf_counter()-start)*1000)
            return result
        finally:
            if p.poll() is None:p.kill()
            job.Close()




