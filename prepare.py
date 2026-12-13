"""Offline extraction from the pinned npm tarball. No lifecycle scripts."""
import base64,hashlib,tarfile,sys
from pathlib import Path
PIN="UarvtqoI5SDloGZX/4OmGbD8D5/2X0cXz2cbKAVhEfUOjBZMhoelwVrxKRHRUKIO2JKru+/25q/zYyEbUduoDA=="
def prepare(file):
    if hashlib.sha512(file.read_bytes()).digest()!=base64.b64decode(PIN):
        raise ValueError("unexpected npm payload")
    dest=Path(__file__).resolve().parent/'engine'
    dest.mkdir(exist_ok=True)
    with tarfile.open(file) as tf:
        for name in ('dist/lilypond.mjs','dist/lilypond.wasm','dist/runtime.data.bin',
                     'src/runtime.mjs','src/dist-files.mjs'):
            data=tf.extractfile('package/'+name).read()
            if name.endswith('runtime.mjs'):
                # Static module graph. The supervisor supplies both binaries via stdin.
                start=data.index(b'let engine\n')
                end=data.index(b'/**',start)
                data=data[:start]+b"import factory from './lilypond.mjs'\nfunction loadEngine(){return factory}\n"+data[end:]
            (dest/Path(name).name).write_bytes(data)
if __name__=='__main__': prepare(Path(sys.argv[1]))

