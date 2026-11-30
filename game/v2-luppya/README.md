# 打地鼠 · 迷你露帕世界新增小游戏（v2）

把「打地鼠 · Monyami Edition」与「迷你露帕世界（Mini Luppya World）」融合的新版本。原版打地鼠美术素材少、画面单调，本版直接复用汉化版《迷你露帕世界》的**全套美术资源**填满画面，并把打地鼠包装成这个小游戏合集里的**第 7 个（新增）小游戏**。

> 原版打地鼠（v1）保持不动；汉化成果（`zh-game/`、`itch-game/recovered/`、`official/` 的汉化 APK）也未改动。本版只读取其美术资源副本。

## 成品

| 文件 | 大小 | 说明 |
|---|---|---|
| `dist/MiniLuppyaWhack.exe` | 96 MB | Windows 单文件，双击即玩，内嵌全部资源 + 本地 HTTP + Edge `--app` 窗口，联网保留 |
| `dist/MiniLuppyaWorld-Whack-1.0.apk` | 13 MB | Android 版（WebView 宿主 + `INTERNET` 权限），已签名，v1/v2/v3 校验通过 |
| `index.html` | — | 网页版入口，用本地 HTTP 打开即可 |

网页版运行：
```bash
cd 打地鼠/v2-luppya
python -m http.server 8901 --bind 127.0.0.1
# 浏览器打开 http://127.0.0.1:8901/
```

## 画面融合（用了哪些资源）

- **首页合集**：夜空/月亮/云/远山/草地背景（`bg/sky_*`、`hill`、`field_grass`）、树丛花朵蝴蝶（`launch/*`）、木牌面板与按钮（`ui/panel.png`、`button*.png`、`clock_plate.png`）、6 个原作小游戏展示卡片 + 高亮「打地鼠 NEW」卡片、露帕吉祥物立绘。
- **HUD**：木牌时钟面板 + 原作图标（时间/金币/连击/奖杯），头像换成露帕。
- **坑洞**：土壤纹理（`field_soil.png`）+ 草皮前沿（`field_grass.png`）+ 草丛（`field_clump.png`），三层遮挡关系保留。
- **角色与结算**：开始页露帕立绘；结算按分数分级用 `lupa_strong.png`（高分）/`result_eat.png`（中）/`lupa_sad.png`（低）。
- **字体**：站酷快乐体（`tools/cute_font.ttf`），与汉化版一致的可爱手写风格。
- **飘星**：换成原作星星/烟花/金币图标。

## 玩法（完整保留原版）

- 视频探头动画（正常/吐舌/开心三态）、金色 +50、黑影 -30、被击中受击动画。
- 三档难度（简单/普通/困难，间隔与停留时长随时间递增）、同屏最多 2 只。
- 连击加成（每 3 连击 +1 倍，上限 5 倍）、暂停菜单（继续/重开/返回合集）、Esc/P 快捷键。
- WebAudio 音效、鼠标锤子光标、移动端触控适配、最高分本地存档。

首页 6 个原作小游戏卡片为展示（点击提示去 itch.io 体验原作），打地鼠是本合集唯一可玩的新增小游戏。

## 打包

- EXE：Node SEA（`build/sea-config.json` 映射 175 个资源）→ postject 注入 → PE subsystem 改 GUI。
- APK：`v2-apkbuild/build_apk.py`，aapt2 → javac → d8 → zipalign → apksigner；WebView 拦截 `https://luppya.local/` 从 assets 供文件，保留联网。
