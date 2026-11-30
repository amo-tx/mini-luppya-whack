# 迷你露帕世界 · 打地鼠项目（Whack-a-Luppya）

独立于汉化项目的打地鼠工程仓库。包含三部分：

| 目录 | 内容 |
|---|---|
| `game/` | 自制 HTML5 打地鼠游戏（独立可运行，Monyami Edition 美术） |
| `v7/` | 七小游戏集成版：把打地鼠作为第 7 个小游戏接入「迷你露帕世界」 |
| `relay/` | 排行榜中继服务器（为打地鼠分数提供 `whack` 榜 + 中文昵称别名转发） |

## 与汉化项目的关系

- **汉化项目**：[`mini-luppya-zh`](https://github.com/amo-tx/mini-luppya-zh) —— 跟随官方更新，只做汉化。
- **本项目**：基于官方 **2026-11-30** 基线叠加打地鼠，**不跟随官方后续更新**（官方 2026-12-04 起的新玩法如 Boss、礼物、周榜不在本项目中）。

两个项目物理隔离、互不依赖。汉化项目的更新不会影响本项目；本项目也不需要因官方更新而重建。

## 构建

### v7 七小游戏 Web 版

```bash
# 资源在 v7/web（pck 需从 v7/project 重新导出）
tools/godot472/Godot_v4.7.2-stable_win64_console.exe --headless \
  --path v7/project --export-pack "Web" v7/web/index.pck
cd v7/web && python -m http.server 8902 --bind 127.0.0.1
```

### v7 双端包

- **EXE**：`v7/build/` 下 `node --experimental-sea-config sea-config.json` → postject 注入 → `patch_subsystem.py` 改 GUI 子系统。资源从 `v7/web` 复制到 `v7/build`。
- **APK**：见汉化项目的 `zh/apk/build_apk.py`（同一套 aapt2 + d8 + apksigner 链路，assets 换成 v7/web）。

### 中继服务器

见 `relay/DEPLOY.md`（Azure VM `wt-win`，`20.18.11.64:8099`，schtasks 弹性重启）。

## 关键实现说明

- **打地鼠动画**：5 段带 alpha 的 VP9 webm，用浏览器 `requestVideoFrameCallback` 抽帧得到 500×500 透明 PNG（peek 35 / happy 8 / hurt 14 / bomb 4 帧），不依赖 ffmpeg。
- **集成点**：`v7/project/scripts/main.gd` 中 195 处 whack 引用（入口、存档、计分、绘制、排行榜规则），`whack.gd` 为游戏逻辑。
- **排名**：`rank.gd` 增加 `whack` 榜与中继 `SERVER`；中继在 VPS 本地建榜（上游 Worker 只认 7 个固定榜），并把中文昵称映射为 `zp+8hex` 别名转发。
- **七个小游戏**：`MINI_GAMES` 数组保持原有 6 个不变，第 7 项 `whack` 追加在末尾。

## 已知限制

- v7 基线为官方 2026-11-30，不含官方 2026-12-04 的新功能。
- 中文名输入在移动端依赖系统 IME，需真机验证。
- 中继的 whack 榜与上游排行榜是两套体系（上游无此榜）。

## 产物

`dist/`（不入库，见 GitHub Release）：

| 文件 | 说明 |
|---|---|
| `MiniLuppyaWH-v7.0.exe` | Windows 单文件（Node SEA） |
| `MiniLuppyaWH-v7.0.apk` | Android WebView 版 |

## 免责声明

非官方项目，仅供学习交流。游戏版权归原作者 lupa_lupa 所有，打地鼠美术来自 Monyami。
