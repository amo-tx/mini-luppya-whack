import zipfile, os
SRC = r"C:\Users\Admin\WorkBuddy\2026-11-01-12-21-19\dist\MiniLuppyaZH-1.1-official20261203.apk"
OUT = r"C:\Users\Admin\WorkBuddy\2026-11-01-12-21-19\build-1.1\apk_unsigned.apk"
rep = {"assets/scripts/main.gdc": r"C:\Users\Admin\WorkBuddy\2026-11-01-12-21-19\build-1.1\gdc\scripts\main.gdc"}
drop = {"META-INF/ZH.SF", "META-INF/ZH.RSA", "META-INF/MANIFEST.MF"}
zin = zipfile.ZipFile(SRC)
if os.path.exists(OUT):
    os.remove(OUT)
zout = zipfile.ZipFile(OUT, "w", zipfile.ZIP_DEFLATED)
for it in zin.infolist():
    if it.filename in drop:
        continue
    if it.filename in rep:
        data = open(rep[it.filename], "rb").read()
        zi = zipfile.ZipInfo(it.filename, date_time=it.date_time)
        zi.compress_type = it.compress_type
        zi.external_attr = it.external_attr
        zout.writestr(zi, data)
        print("replaced", it.filename, it.file_size, "->", len(data))
    else:
        zout.writestr(it, zin.read(it.filename))
zout.close(); zin.close()
print("ok", os.path.getsize(OUT))
