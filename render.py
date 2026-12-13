"""Trusted CLI. Only the UTF-8 source on stdin is caller controlled."""
from pathlib import Path
import hashlib,json,sys,tempfile,os
from runner import run,Reject
from validate import validate

def publish(src,reply,dest):
    files=validate(reply)
    fingerprint=hashlib.sha256(src).hexdigest()
    manifest={'source_sha256':fingerprint,'profile':'svg-minimal-1','engine':'sightread-0.2.0',
              'artifacts':{k:hashlib.sha256(v).hexdigest() for k,v in files.items()}}
    if dest.exists():raise FileExistsError('new directory required')
    with tempfile.TemporaryDirectory(dir=dest.parent) as tmp:
        staging=Path(tmp)/'complete'
        staging.mkdir()
        for name,data in files.items():(staging/name).write_bytes(data)
        (staging/'manifest.json').write_text(json.dumps(manifest,indent=2))
        staging.rename(dest)
    return manifest

def main():
    src=sys.stdin.buffer.read(65537)
    try:
        reply=run(src)
        if reply['code']!=0:
            print(json.dumps({'error':'compile','diagnostic':reply['logs'][-512:]}),file=sys.stderr)
            return 2
        print(json.dumps(publish(src,reply,Path(sys.argv[1]))))
    except Reject as ex:
        print(json.dumps({'error':str(ex) if len(ex.args)==1 and isinstance(ex.args[0],str) else 'runtime'}),file=sys.stderr)
        return 3
    except Exception:
        print('{"error":"input, output, environment or storage rejected"}',file=sys.stderr)
        return 4
    return 0
if __name__=='__main__':sys.exit(main())

