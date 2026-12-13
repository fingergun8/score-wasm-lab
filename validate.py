"""Small positive profile for LilyPond SVG backend and Standard MIDI Files."""
import base64, io, math, re, struct, xml.etree.ElementTree as ET
from defusedxml import ElementTree as safe

def require(ok):
    if not ok: raise ValueError("unsupported artifact")

NS="http://www.w3.org/2000/svg"
NUM=r"-?\d{1,6}(?:\.\d{1,8})?"
POS=r"\d{1,4}(?:\.\d{1,8})?"
PAINT="fill stroke stroke-width stroke-linejoin stroke-linecap transform"
ATTR={'svg':'width height viewBox version','g':'transform',
      'text':'font-size font-family font-weight font-style text-anchor fill',
      'tspan':'','path':'d '+PAINT,'line':'x1 y1 x2 y2 '+PAINT,
      'rect':'x y width height rx ry '+PAINT,'polygon':'points '+PAINT}
CONST={'version':'1.2','stroke':'currentColor','fill':'currentColor',
       'stroke-linejoin':'round','stroke-linecap':'round','font-family':'serif',
       'font-style':'italic','font-weight':'bold','text-anchor':'start'}

def svg(data):
    require(0<len(data)<=2500000)
    tree=safe.fromstring(data,forbid_dtd=True)
    count=0
    def rebuild(old,parent='',depth=0):
        nonlocal count
        count+=1
        require(depth<=16 and count<=25000 and old.tag.startswith('{'+NS+'}'))
        tag=old.tag.split('}',1)[1]
        require(not (old.tail or '').strip())
        if tag=='style':
            require(parent=='svg' and not len(old) and old.attrib=={'type':'text/css'}
                    and (old.text or '').strip()=='tspan { white-space: pre; }')
            return None
        require(tag in ATTR and ((tag=='svg' and not parent) or
                (parent in ('svg','g') and tag not in ('svg','tspan')) or
                (parent=='text' and tag=='tspan')))
        if tag=='tspan':
            require(old.attrib.pop('{http://www.w3.org/XML/1998/namespace}space','preserve')=='preserve')
        require(set(old.attrib)<=set(ATTR[tag].split()))
        out=ET.Element(tag)
        if tag=='svg':
            out.set('xmlns',NS)
            require({'width','height','viewBox'}<=old.attrib.keys())
        for k,v in old.attrib.items():
            require(len(v)<=32768)
            if k in CONST:require(v==CONST[k])
            elif tag=='svg' and k in ('width','height'):
                require(re.fullmatch(POS+'mm',v) and 1<=float(v[:-2])<=600)
            elif k=='viewBox':
                require(re.fullmatch(' '.join([NUM]*4),v))
                require(all(1<=float(t)<=2000 for t in v.split()[2:]))
            elif k=='transform':
                require(v.endswith(chr(41)))
                transforms=v.split(') ')
                require(len(transforms)<=2)
                original=v
                for term in transforms:
                    v=term if term.endswith(')') else term+')'
                    require(re.fullmatch(r'(translate|scale)\(('+NUM+'), ('+NUM+r')\)',v))
                    a,b=map(float,v.split('(')[1][:-1].split(','))
                    require(max(abs(a),abs(b))<=(2 if v.startswith('scale') else 2000))
                v=original
            elif k in ('d','points'):
                require(re.fullmatch(r'[MLHVCSQTAZmlhvcsqtaz0-9., \n-]+' if k=='d' else r'[0-9., \n-]+',v))
                require(not re.search(r'\d{8}',v))
            else:require(re.fullmatch(NUM,v) and abs(float(v))<=2000)
            out.set(k,v)
        if tag=='tspan':
            require(len(old.text or '')<=1024)
            out.set('{http://www.w3.org/XML/1998/namespace}space','preserve')
            out.text=old.text
        else:require(not (old.text or '').strip())
        for child in old:
            node=rebuild(child,tag,depth+1)
            if node is not None:out.append(node)
        return out
    clean=rebuild(tree)
    require(len(clean)>0)
    return ET.tostring(clean,encoding='utf-8')

def midi(data):
    require(14<=len(data)<=524288 and data[:8]==b'MThd\0\0\0\6')
    mode,n,ppq=struct.unpack('>HHH',data[8:14])
    require(mode in (0,1) and 1<=n<=32 and (mode or n==1) and 24<=ppq<=4096)
    stream=io.BytesIO(data[14:])
    events=0
    for _ in range(n):
        require(stream.read(4)==b'MTrk')
        length=struct.unpack('>I',stream.read(4))[0]
        raw=stream.read(length)
        require(len(raw)==length)
        track=io.BytesIO(raw)
        def byte():
            b=track.read(1)
            require(b)
            return b[0]
        def vlq():
            v=0
            for _ in range(4):
                b=byte()
                v=128*v+(b&127)
                if b<128:return v
            raise ValueError('VLQ')
        running=None
        ticks=0
        while True:
            events+=1
            ticks+=vlq()
            require(events<=50000 and ticks<=ppq*2048)
            first=byte()
            if first==255:
                running=None
                meta=byte()
                size=vlq()
                require(size<=4096)
                payload=track.read(size)
                require(len(payload)==size)
                if meta==47:
                    require(size==0 and track.tell()==length)
                    break
                if meta in (1,3,4):continue
                require({81:3,88:4,89:2}.get(meta)==size)
                if meta==81:require(100000<=int.from_bytes(payload,'big')<=2000000)
            else:
                if first>=128:
                    running=first
                    first=byte()
                require(running is not None and running>>4 in (8,9,12) and first<128)
                if running>>4!=12:require(byte()<128)
    require(not stream.read(1))
    return data

def validate(reply):
    require(reply['code']==0 and 0<len(reply['files'])<=9)
    pages={}
    total=0
    music=None
    for name,b64 in reply['files']:
        require(isinstance(b64,str) and len(b64)<4000000)
        data=base64.b64decode(b64,validate=True)
        total+=len(data)
        require(total<=8388608)
        if name=='score.midi':
            require(music is None)
            music=midi(data)
        else:
            match=re.fullmatch(r'score(?:-([1-9]\d{0,3}))?\.svg',name)
            require(match)
            idx=int(match[1] or 0)
            require(idx not in pages)
            pages[idx]=svg(data)
    nums=sorted(pages)
    require(1<=len(nums)<=8 and (len(nums)==1 or nums[0]>0))
    require(nums==list(range(nums[0],nums[0]+len(nums))))
    result={f'page-{i}.svg':pages[j] for i,j in enumerate(nums,1)}
    if music:result['score.midi']=music
    return result

