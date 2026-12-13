"""Trusted baseline only. Never invoke from a service or pass in user material."""
import json,subprocess,hashlib,sys,time
from pathlib import Path
root=Path(__file__).resolve().parent
out=Path(sys.argv[2]).resolve()
out.mkdir(exist_ok=False)
exe=Path(sys.argv[1]).resolve()
timings={}
for file,digest in json.loads((root/'trusted.json').read_text()).items():
    src=root/'cases'/file
    if hashlib.sha256(src.read_bytes()).hexdigest()!=digest:raise RuntimeError('unreviewed fixture')
    name=src.stem
    t=time.perf_counter()
    p=subprocess.run([exe,'-dno-point-and-click','-dbackend=svg','--svg','-o',name,src],
                     stdout=subprocess.PIPE,stderr=subprocess.STDOUT,cwd=out,timeout=90)
    timings[name]=dict(code=p.returncode,elapsed_ms=round((time.perf_counter()-t)*1000))
    (out/(name+'.log')).write_bytes(p.stdout)
    print(name,timings[name],flush=True)
(out/'native.json').write_text(json.dumps(timings,indent=2))

