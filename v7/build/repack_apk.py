import zipfile, os, sys, shutil

SRC = r"C:\Users\Admin\WorkBuddy\2026-11-01-12-21-19\dist\MiniLuppyaZH-1.1-official20261203.apk"
OUT = r"C:\Users\Admin\WorkBuddy\2026-11-01-12-21-19\build-1.1\apk_unsigned.apk"
rep = {
    "assets/scripts/lang.gdc":   r"C:\Users\Admin\WorkBuddy\2026-11-01-12-21-19\build-1.1\gdc\scripts\lang.gdc",
    "assets/scripts/gazua.gdc":  r"C:\Users\Admin\WorkBuddy\2026-11-01-12-21-19\build-1.1\gdc\scripts\gazua.gdc",
}
drop = {"META-INF/ZH.SF", "META-INF/ZH.RSA", "META-INF/MANIFEST.MF"}

zin = zipfile.ZipFile(SRC)
if os.path.exists(OUT):
    os.remove(OUT)
zout = zipfile.ZipFile(OUT, "w", zipfile.ZIP_DEFLATED)
n = 0
for item in zin.infolist():
    if item.filename in drop:
        continue
    if item.filename in rep:
        data = open(rep[item.filename], "rb").read()
        zi = zipfile.ZipInfo(item.filename, date_time=item.date_time)
        zi.compress_type = item.compress_type
        zi.external_attr = item.external_attr
        zout.writestr(zi, data)
        print("replaced", item.filename, item.file_size, "->", len(data))
        n += 1
    else:
        zout.writestr(item, zin.read(item.filename))
zout.close()
zin.close()
print("done, replaced", n, "entries; out =", OUT, os.path.getsize(OUT))
