"""Black-box check of four captured parser runs from the lab."""
from pathlib import Path
import re,sys,json
folder=Path(sys.argv[1])
result={}
for name,expected in [('before',(2,3,2)),('legacy',(2,3,2)),('after',(4,5,0)),
                      ('negative',(0,0,3)),('stored',(4,5,0))]:
    text=(folder/(name+'.html')).read_text(encoding='utf8')
    got=(text.count('mw-ext-score noresize'),text.count('<img '),text.count('mw-ext-score-disabled'))
    if got!=expected:raise ValueError((name,got,expected))
    for path in re.findall(r'(?:src|data-mw-midi)="(/images/lilypond/[a-z0-9./-]+)"',text):
        if not (folder/'core'/path[1:]).is_file():raise ValueError('missing image or MIDI')
    result[name]={'rendered':got[0],'images':got[1],'disabled':got[2]}
print(json.dumps(result,indent=2))

