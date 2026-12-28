"""pack_icns.py <iconset folder> <out.icns>: an .icns is a header plus tagged PNGs."""
import struct,sys
from pathlib import Path
d=Path(sys.argv[1]);T={'icp4':'16x16','ic11':'16x16@2x','icp5':'32x32','ic12':'32x32@2x','ic07':'128x128','ic13':'128x128@2x','ic08':'256x256','ic14':'256x256@2x','ic09':'512x512','ic10':'512x512@2x'}
b=b''.join(k.encode()+struct.pack('>I',len(p)+8)+p for k,p in ((k,(d/f'icon_{n}.png').read_bytes()) for k,n in T.items()))
Path(sys.argv[2]).write_bytes(b'icns'+struct.pack('>I',len(b)+8)+b)
