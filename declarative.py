"""Option 5, rendering only. Fixed score independently encoded in MusicXML."""
import verovio,time,json,sys,io,base64
from pathlib import Path
import mido
root=Path(__file__).resolve().parent
rows=[]
for i in range(3):
    start=time.perf_counter()
    t=verovio.toolkit()
    if not t.loadFile(str(root/'cases/johnnys-in-town.musicxml')):raise RuntimeError('import')
    n=t.getPageCount()
    length=sum(len(t.renderToSVG(j+1).encode()) for j in range(n))
    tick=time.perf_counter()
    midi=mido.MidiFile(file=io.BytesIO(base64.b64decode(t.renderToMIDI())))
    rows.append(dict(load_and_svg_ms=round((tick-start)*1000),pages=n,bytes=length,
                     midi_attacks=sum(m.type=='note_on' and bool(m.velocity) for track in midi.tracks for m in track)))
print(rows)
Path(sys.argv[1]).write_text(json.dumps(rows,indent=2))

