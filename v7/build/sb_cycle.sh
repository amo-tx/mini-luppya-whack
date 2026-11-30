#!/bin/bash
# 快速迭代：导出 pck -> 提取 main.gdc -> 重打 APK -> 对齐签名 -> 装机 -> 抓日志/截图
set -e
ROOT=/c/Users/Admin/WorkBuddy/2026-11-01-12-21-19
PROJ=C:/Users/Admin/AppData/Local/Temp/v11proj
BT=/c/Users/Admin/android-sdk/build-tools/34.0.0
ADB=/c/Users/Admin/android-sdk/platform-tools/adb.exe
cd "$ROOT"

./tools/godot472/Godot_v4.7.2-stable_win64_console.exe --headless --path "$PROJ" \
  --export-pack "Web" "$ROOT/build-1.1/index.pck" 2>&1 | grep -iE "SCRIPT ERROR|Parse Error" | head -5 || true
ls -la build-1.1/index.pck

rm -rf build-1.1/gdc
./tools/gdre/gdre_tools.exe --headless --extract="$ROOT/build-1.1/index.pck" \
  --output="$ROOT/build-1.1/gdc" --include="res://scripts/main.gdc" >/dev/null 2>&1 || true
ls -la build-1.1/gdc/scripts/main.gdc

cd build-1.1
python repack_main.py
$BT/zipalign.exe -p -f 4 apk_unsigned.apk apk_aligned.apk
$BT/apksigner.bat sign --ks "$ROOT/official/zh.keystore" --ks-pass pass:zh123456 \
  --ks-key-alias zh --out probe.apk apk_aligned.apk 2>&1 | tail -2
$ADB install -r probe.apk 2>&1 | tail -1
$ADB logcat -c
$ADB shell monkey -p com.fegame.catchluppya -c android.intent.category.LAUNCHER 1 >/dev/null 2>&1
sleep 16
$ADB logcat -d 2>/dev/null | grep -a "\[SB\]" | sed 's/^.*godot *: //' | head -30
$ADB exec-out screencap -p > sb.png
python -c "from PIL import Image; im=Image.open('sb.png'); im.resize((im.width//3,im.height//3)).save('sb_s.png')"
echo "SHOT: build-1.1/sb_s.png"
