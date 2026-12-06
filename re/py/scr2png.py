import sys
from PIL import Image
PAL=[(0,0,0),(0,0,205),(205,0,0),(205,0,205),(0,205,0),(0,205,205),(205,205,0),(205,205,205)]
BR=[(0,0,0),(0,0,255),(255,0,0),(255,0,255),(0,255,0),(0,255,255),(255,255,0),(255,255,255)]
def conv(d,out):
    im=Image.new('RGB',(256,192))
    for y in range(192):
        for x in range(256):
            a=((y&0xC0)<<5)|((y&7)<<8)|((y&0x38)<<2)|(x>>3)
            bit=(d[a]>>(7-(x&7)))&1
            at=d[6144+(y>>3)*32+(x>>3)] if len(d)>=6912 else 0x38
            pal=BR if at&0x40 else PAL
            im.putpixel((x,y), pal[at&7] if bit else pal[(at>>3)&7])
    im.resize((512,384),Image.NEAREST).save(out)
for p in sys.argv[1:]:
    conv(open(p,'rb').read(),'out/'+p.split('/')[-1].replace('.bin','.png'))
