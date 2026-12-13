"""Local acceptance fixture for a disposable SQLite installation only.
Takes quarantined records from measure.py. Do not use as an importer."""
import base64,hashlib,json,sys,xml.etree.ElementTree as ET
from pathlib import Path
from validate import validate,require
root=Path(__file__).resolve().parent
def serialize(s):
    return f's:{len(s.encode())}:"{s}";'
def key(src):
    s='a:6:{'+''.join(serialize(k)+v for k,v in [
        ('code',serialize(src)),('lang',serialize('lilypond')),('note-language',serialize('nederlands')),
        ('raw','b:1;'),('ExtVersion','i:1;'),('LyVersion',serialize('2.26.0-local-wasm-v1'))])+'}'
    value=int(hashlib.sha1(s.encode()).hexdigest(),16)
    chars=''
    for _ in range(31):
        value,i=divmod(value,36)
        chars='0123456789abcdefghijklmnopqrstuvwxyz'[i]+chars
    return chars
def seed(runs,cache):
    cache.mkdir(exist_ok=False)
    blocks=[]
    for name in ('mediawiki','verse','chorus','johnny'):
        src=(root/'cases'/f'{name}.ly').read_text(encoding='utf8').strip()
        blocks.append('<score raw="1">'+src+'</score>')
        files=validate(json.loads((runs/f'{name}-1.json').read_text()))
        h=key(src)
        folder=cache/h[0]/h[1]/h
        folder.mkdir(parents=True)
        prefix=h[:8]
        meta={'midiStored': 'score.midi' in files}
        if '--legacy' in sys.argv:meta={}
        pages=[p for p in files if p.endswith('.svg')]
        for i,p in enumerate(pages,1):
            file=prefix+('' if len(pages)==1 else '-'+str(i))+'.svg'
            (folder/file).write_bytes(files[p])
            attrs=ET.fromstring(files[p]).attrib
            meta[file]={'size':[round(float(attrs[a][:-2])*101/25.4) for a in ('width','height')]}
        if 'score.midi' in files:(folder/(prefix+'.midi')).write_bytes(files['score.midi'])
        (folder/(prefix+'.json')).write_text(json.dumps(meta))
    (cache.parent/'fixture.wiki').write_text('\n\n'.join(blocks)+'\n',encoding='utf8',newline='\n')
    (cache.parent/'negative.wiki').write_text('\n'.join([blocks[1].replace('raw="1"','raw="1" sound="1"'),
              '<score>{c}</score>','<score raw="1">{d}</score>']),encoding='utf8',newline='\n')
if __name__=='__main__':seed(Path(sys.argv[1]),Path(sys.argv[2]))


