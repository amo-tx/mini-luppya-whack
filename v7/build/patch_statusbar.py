"""把 Godot 引擎 Android 侧的沉浸模式改成「从不隐藏系统栏」。

目标方法 org.godotengine.godot.Godot.enableImmersiveMode(ZZ)V：
  003b: 38 05 0e 00   if-eqz v5, +0x0e     ; v5=useImmersive, 为真时进入 hide(systemBars)
改成：
  003b: 28 0e 00 00   goto +0x0e, nop      ; 永远跳到 show 分支，系统栏不再被隐藏
"""
import hashlib
import struct
import zipfile

SRC_APK = r"C:\Users\Admin\WorkBuddy\2026-11-01-12-21-19\dist\MiniLuppyaZH-1.1.1.apk"
OUT_DEX = r"C:\Users\Admin\WorkBuddy\2026-11-01-12-21-19\build-1.1\classes_patched.dex"
OFF = 0x238E12
OLD = bytes.fromhex("38050e00")
NEW = bytes.fromhex("280e0000")

zin = zipfile.ZipFile(SRC_APK)
dex = bytearray(zin.read("classes.dex"))
print("dex size", len(dex))

cur = bytes(dex[OFF:OFF + 4])
assert cur == OLD, f"unexpected bytes {cur.hex()}"

dex[OFF:OFF + 4] = NEW
print("patched at", hex(OFF), OLD.hex(), "->", NEW.hex())

# 修正 header: checksum(adler32, bytes[12:]) 与 signature(sha1, bytes[32:])
import zlib
sig = hashlib.sha1(bytes(dex[32:])).digest()
dex[12:32] = sig
chk = zlib.adler32(bytes(dex[12:])) & 0xFFFFFFFF
struct.pack_into("<I", dex, 8, chk)
print("sha1", sig.hex()[:16], "adler32", hex(chk))

open(OUT_DEX, "wb").write(dex)
print("wrote", OUT_DEX)
