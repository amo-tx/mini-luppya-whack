import struct, sys, shutil

src = sys.argv[1]
f = open(src, 'r+b')
data = f.read()
e_lfanew = struct.unpack('<I', data[0x3C:0x40])[0]
assert data[e_lfanew:e_lfanew + 4] == b'PE\0\0', 'not PE'
opt = e_lfanew + 24
magic = struct.unpack('<H', data[opt:opt + 2])[0]
assert magic in (0x10B, 0x20B), hex(magic)
off = opt + 0x44
cur = struct.unpack('<H', data[off:off + 2])[0]
print('magic', hex(magic), 'subsystem before', cur)
if cur != 2:
    f.seek(off)
    f.write(struct.pack('<H', 2))
    print('patched to 2 (GUI)')
f.close()
data = open(src, 'rb').read()
print('subsystem after', struct.unpack('<H', data[off:off + 2])[0])
