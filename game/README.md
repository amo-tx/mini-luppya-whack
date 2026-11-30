# 打地鼠 · Monyami Edition 🐹

一只鸣潮露帕 Q 版表情包小人从洞里探头张望——趁她缩回去之前敲她！

一个零依赖、三端同源的小游戏：**浏览器直接打开 / Windows 单文件 exe / 安卓 APK**，全部基于同一份 `index.html` + `assets/`。

## 玩法

| 目标 | 效果 |
|---|---|
| 🐹 普通小人（探头 / 吐舌 / 挥手，三种动画随机） | +10 |
| ⭐ 金色小人（兴奋举手动画） | +50 |
| 💀 红底黑影（别碰！） | -30，连击清零，屏幕震动 |
| 🔥 连击 | 每 3 连击倍率 +1，最高 ×5 |

- 60 秒限时，出洞间隔随时间递减（620ms → 260ms），后期还会双开
- 最高分本地保存（浏览器 localStorage / 安卓 WebView DOM Storage）
- 鼠标是锤子，点击挥击；触屏直接点

## 角色出场

所有探头动画都是**带透明通道的 VP9 WebM**（源 mp4/gif 经 chroma-key 抠底转制）：

| 文件 | 用途 | 来源 |
|---|---|---|
| `normal-peek.webm` | 普通探头 | twitter-gif-2114227280289648812 |
| `normal-tongue.webm` | 吐舌 | twitter-gif-2098260242631209343 |
| `normal-happy.webm` | 挥手 | twitter-gif-2115664936106127535 |
| `golden.webm` | 金色小人 | twitter-gif-2115308952200323474 |
| `hurt.webm` | 被敲中的反应 | twitter-gif-2114572828385419500 |
| `bomb.webm` | 炸弹（红底黑影） | twitter-gif-2116364546818392327 |
| `charge.gif` | 角落装饰「充电中」 | 露帕充电中.gif |
| 其余 jpg/png | 开始/结算界面插图、头像、图标 | monyami 表情包 |

## 目录结构

```
index.html          # 游戏本体（单页，无外部依赖）
assets/             # 全部美术与视频资源
build/              # Windows exe 打包工程（Node SEA）
  server.js         # SEA 宿主：回环 HTTP + Edge/Chrome --app 窗口
  sea-config.json   # 资源内嵌清单
dist/
  WhackAMole-Monyami.exe        # Windows 版（双击即玩，约 85MB）
  WhackAMonyami-1.0.apk         # 安卓版（minSdk 26，约 1.5MB）
```

## Windows 版实现

Node 22 SEA（Single Executable Application）把 `index.html` + 15 个资源文件内嵌进 exe，
运行时起一个只监听 `127.0.0.1` 的 HTTP 服务（支持 Range 请求，供视频拖放），
再用系统自带 Edge/Chrome 以 `--app=` 无边框窗口打开。关闭窗口后宿主进程通过心跳超时自动退出。
无控制台黑框（PE Subsystem 字节补丁），离线可用。

## 安卓版实现

标准 WebView 宿主 Activity（无 Gradle，aapt2/javac/d8/apksigner 离线构建链），
游戏原样打进 `assets/`，`file:///android_asset/` 加载。
`muted + playsinline + setMediaPlaybackRequiresUserGesture(false)` 保证视频自动播放。

## 声明

- 游戏美术素材来自网络流传的鸣潮（Wuthering Waves）露帕 Q 版同人表情包（monya 风格），
  版权归原绘制者与库洛游戏所有，本项目仅作非商业性个人娱乐用途。
- 调试签名（keytool 生成的 debug.keystore）。正式发布请更换你自己的签名密钥。
