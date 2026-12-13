"""Compare quarantined records to trusted native output. Never execute a score."""
import json,base64,io,hashlib,sys
from pathlib import Path
from collections import Counter
import mido
from validate import validate,svg,ET,require
from render import publish
root=Path(__file__).resolve().parent
raw=Path(sys.argv[1])
native=Path(sys.argv[2])
out=Path(sys.argv[3])
out.mkdir(exist_ok=True)
def sequence(b):
    midi=mido.MidiFile(file=io.BytesIO(b))
    ticks=midi.ticks_per_beat
    notes,events=[],[]
    for i,t in enumerate(midi.tracks):
        tick=0
        for m in t:
            tick+=m.time
            if m.type in ('text','track_name','instrument_name'):continue
            events.append((i,tick/ticks,str(m.copy(time=0))))
            if m.type=='note_on' and m.velocity:notes.append((i,tick/ticks,m.note))
    return Counter(notes),events,[m.tempo for t in midi.tracks for m in t if m.type=="set_tempo"]
def diff(a,b):
    x,y=ET.fromstring(a),ET.fromstring(b)
    def annotations(z):return [s.text for s in z.iter() if s.tag.endswith('}tspan')]
    def paths(z):return Counter(s.get('d') for s in z.iter() if s.tag.endswith('}path'))
    pa,pb=paths(x),paths(y)
    return dict(text_order_equal=annotations(x)==annotations(y),text_multiset_equal=Counter(annotations(x))==Counter(annotations(y)),tspans=len(annotations(x)),
                same_box=x.get('viewBox')==y.get('viewBox'),paths=[pa.total(),pb.total()],
                same_glyph_paths=(pa&pb).total(),identical=a==b)
rows=[]
for p in sorted(raw.glob('*.json')):
    case=p.stem.split('-')[0]
    r=json.loads(p.read_text())
    row={'case':case,**{k:v for k,v in r.items() if k not in ['logs','files']}}
    rows.append(row)
    if r['code']:continue
    data=validate(r)
    row['bytes']={k:len(v) for k,v in data.items()}
    if not p.stem.endswith('-1'):continue
    src=(root/'cases'/(case+'.ly')).read_bytes()
    publish(src,r,out/case)
    files=sorted(native.glob(case+'*.svg'))
    row['pages']=[]
    for i,file in enumerate(files,1):
        a=svg(file.read_bytes())
        b=data[f'page-{i}.svg']
        row['pages'].append(diff(a,b))
    if files:require(len(files)==sum(k.endswith('.svg') for k in data))
    mid=native/(case+'.mid')
    if mid.exists():
        a,x,ta=sequence(mid.read_bytes())
        b,y,tb=sequence(data['score.midi'])
        row['midi']=dict(attacks=[a.total(),b.total()],native_only=(a-b).total(),wasm_only=(b-a).total(),
                         native_us_per_quarter=ta,wasm_us_per_quarter=tb,same_events=x==y,same_timed_multiset=Counter(x)==Counter(y),event_count=[len(x),len(y)],binary_equal=mid.read_bytes()==data['score.midi'])
(out/'summary.json').write_text(json.dumps(rows,indent=2))
for row in rows:print(row)

