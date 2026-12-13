"""A/B the Score default with the pinned, reviewed fixtures only."""
import hashlib,sys,mido,json,subprocess,io,time
from pathlib import Path
from runner import run,ROOT
from validate import validate,midi
out=Path(sys.argv[2]).resolve()
out.mkdir(exist_ok=False)
trusted=json.loads((ROOT/'trusted.json').read_text())
old=r'\context { \Score tempoWholesPerMinute = #(ly:make-moment 100 4) }'
def events(data):
    tracks=mido.MidiFile(file=io.BytesIO(midi(data))).tracks
    return [[(m.time,m.type,getattr(m,'tempo',None),getattr(m,'note',None),getattr(m,'velocity',None))
             for m in track if m.type not in ('text','instrument_name','track_name')] for track in tracks]
rows=[]
for name in ['Time_signature','C_major','Dorian_mode','Major_scale','Ode_to_Joy','explicit']:
    source='Time_signature' if name=='explicit' else name
    file=source+'.ly'
    data=(ROOT/'cases'/file).read_bytes()
    if hashlib.sha256(data).hexdigest()!=trusted[file]:raise RuntimeError('fixture changed')
    text=data.decode()
    if name=='explicit':text=text.replace('f a c',r'\tempo 4 = 90 f a \tempo 4 = 72 c')
    assert text.count(old)==1
    row={'case':name}
    for label,code in [('old',text),('new',text.replace(old,r'\tempo 4 = 100'))]:
        key=name+label
        (out/(key+'.ly')).write_text(code,encoding='utf8')
        subprocess.run([Path(sys.argv[1]).resolve(),'-dno-point-and-click','-dbackend=svg','--svg',key+'.ly'],
                       cwd=out,check=True,timeout=90,capture_output=True)
        native=events((out/(key+'.mid')).read_bytes())
        if label=='old':baseline=native
        else:row['native_unchanged']=native==baseline
        if label=='new' or name=='explicit':
            r=run(code.encode())
            wasm=events(validate(r)['score.midi'])
            row[label+'_matches']=wasm==baseline
            row[label+'_matches_corresponding_native']=wasm==native
            row[label+'_wasm_tempi']=[e[2] for t in wasm for e in t if e[1]=='set_tempo']
        row['native_tempi']=[e[2] for t in baseline for e in t if e[1]=='set_tempo']
    print(row,flush=True)
    rows.append(row)
    (out/'tempo.json').write_text(json.dumps(rows,indent=2))

