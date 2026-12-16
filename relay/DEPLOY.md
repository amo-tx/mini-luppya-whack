# 排行榜中继 · 已部署

## 现状

游戏原服务器 `https://mini-luppya-rank.febrero0713.workers.dev` 在国内被 **SNI 阻断**：DNS 被投毒到 `31.13.95.17`（Facebook IP）；绕过 DNS 直连真实 IP `104.21.9.38` 后 TCP 能连、**TLS 被按 SNI 重置**，换 8443/2053/2083/2087/2096 备用端口结果一样。客户端层面无解，只能换国内可达地址。

已在自有 VPS 上部署中继。

| 项 | 值 |
|---|---|
| 中继地址 | `http://20.18.11.64:8099` |
| 上游 | `https://mini-luppya-rank.febrero0713.workers.dev` |
| 服务器 | Azure `wt-win`（Japan East, Windows）· 资源组 `WTWIN-RG` |
| 公网 IP | `20.18.11.64`（Static，不会变） |
| 程序 | `C:\luppya-relay\rank_relay.py` · Python 3.11.9 |
| 守护 | 计划任务 `LuppyaRelay`（SYSTEM / 开机启动 / 崩溃 5s 重启） |
| 日志 | `C:\luppya-relay\relay.log` |
| 放行 | Windows 规则 `LuppyaRelay8099` + NSG `Allow-LuppyaRelay8099`(prio 1007) |

实测：国内裸网络 `GET /board` → `200`，0.43–0.48s，58KB 真实榜单；强杀进程后 12s 内自动恢复。

## 为什么不用 443 / 为什么能走 HTTP

- 443 被 sing-box（SS-2022）占用，且是私有协议不是 HTTP，无法复用；8787 被 `Microsoft-HTTPAPI` 占用；8080 是 twitter2qq 控制台。故新开 8099。
- 游戏用 Godot 的 `HTTPRequest`，底层是引擎自带原生 socket，**不经过 Android Java 网络栈**，所以 `targetSdk=36` 的明文流量限制对它不生效。真机已加载出 425 名玩家榜单，无需域名与证书。

## 游戏侧改动

`scripts/rank.gd` 第 9 行：

```gdscript
const SERVER = "http://20.18.11.64:8099"   # 原: https://mini-luppya-rank.febrero0713.workers.dev
```

重新导出 `rank.gdc` 后替换进 APK，并保持 `assets/assets.sparsepck` 已移除（这是早前闪退的根因，见项目日志）。

## 运维

```bash
# 看监听
az vm run-command invoke -g WTWIN-RG -n wt-win --command-id RunPowerShellScript \
  --scripts @- <<< 'Get-NetTCPConnection -State Listen -LocalPort 8099'

# 重启服务
az vm run-command invoke -g WTWIN-RG -n wt-win --command-id RunPowerShellScript \
  --scripts @- <<< 'Restart-ScheduledTask -TaskName LuppyaRelay'

# 国内验证
curl -s -m 20 --noproxy '*' -o /dev/null -w "%{http_code}\n" http://20.18.11.64:8099/board
```

## 安全边界

只放行游戏真正用到的 **26 个**主游戏路由，外加伴侣小游戏的 `/goguma/*` 前缀（仅 5 个子路径），其余 404（响应体是 `{"error": "bad_route"}`，可与上游的 `{"error":"not_found"}` 区分），不是开放代理。请求体上限 256KB，上游超时 12s。

| 路由 | 用途 | 来源 |
|---|---|---|
| `/board` | 榜单首页（8 个分类各前 100） | rank.gd |
| `/page?board=&page=` | 榜单分页（第 101 名往后） | rank.gd |
| `/me?device=` | 我的排名 | rank.gd |
| `/version` | 版本检查（含 url / note） | rank.gd |
| `/name` | 设置昵称 | rank.gd |
| `/submit` | 提交成绩 | rank.gd |
| `/run` | 开始一局 | rank.gd |
| `/life` | 体力 | rank.gd |
| `/stats` | 统计 | rank.gd |
| `/rainbow` | 彩蛋 | rank.gd |
| `/time` | 服务器时钟校准（2026-12-03 版新增） | rank.gd |
| `/gifts?device=` | 每周礼包列表（2026-12-03 版新增） | rank.gd |
| `/claim` | 领取礼包（2026-12-03 版新增） | rank.gd |
| `/boss?device=` | 周常 Boss 状态（2026-12-03 版新增） | boss.gd |
| `/boss_tap` | 周常 Boss 敲击 | boss.gd |
| `/boss_give` | 周常 Boss 投喂 | boss.gd |
| `/boss_claim` | 周常 Boss 领奖 | boss.gd |
| `/boss_claim_all` | 周常 Boss 一键全领（POST） | boss.gd |
| `/boss_week?device=` | **周常 Boss 周榜（点击 / 投入两个榜）** | boss.gd `fetch_week` |
| `/icon` | 头像设置（POST） | rank.gd |
| `/bar` | 配色条设置（POST） | rank.gd |
| `/backup` | 云存档上传 | backup.gd |
| `/restore` | 云存档恢复 | backup.gd |
| `/market` | 冲月下注行情 | gazua.gd |
| `/goguma/<path>` | **伴侣小游戏《快逃！红薯！》排行榜**（`/goguma` 前缀整体转发到 `GOGUMA_UPSTREAM`，目前放行 `/board /me /name /submit /run`） | goguma `rank.gd`（`SERVER` 已改为 `http://20.18.11.64:8099/goguma`） |

> **踩坑记录**：初版只放了 6 个路由，导致「冲月」小游戏拿不到行情、榜单第 101 名往后全部显示「加载失败」。补路由不需要重打包 APK——APK 只认 `SERVER` 常量，路由在服务端控制。
>
> 2026-12-03 版官方新增 7 条路由（`/time` `/gifts` `/claim` `/boss` `/boss_tap` `/boss_give` `/boss_claim`），已同步补入。旧版客户端不会调用它们，补上不影响兼容。
>
> **2026-12-07 补 `/boss_week` `/boss_claim_all` `/icon` `/bar`**：周常 Boss 的「点击 / 投入」周榜走 `GET /boss_week`，该路由一直不在白名单，中继直接回 `{"error":"bad_route"}`，客户端只看到「순위표를 받지 못했어요 · 잠시 뒤에 다시 열어 주세요」（无法加载排行 · 稍后再试）。同理 `/icon` `/bar`（头像与配色保存）、`/boss_claim_all`（一键领奖）也在漏。判断方法：响应体是 `bad_route` 才是白名单缺失，`not_found` 是上游自己没有该路由（GET 打 POST-only 路由就会这样）。
>
> **2026-12-16 新增 `/goguma/*` 前缀路由**：伴侣小游戏《快逃！红薯！》使用独立上游 `https://goguma-rank.febrero0713.workers.dev`，国内直连超时（同 worker 域被阻断 / SNI 无响应），导致游戏内排行榜「加载失败」。中继现把 `/goguma/<子路径>` 原样转发到 `GOGUMA_UPSTREAM`（默认上述 worker，可用环境变量覆盖），仅放行 `/board` `/me` `/name` `/submit` `/run` 五个子路径，其他子路径和以前一样回 `bad_route`。游戏端 `rank.gd` 的 `SERVER` 由 `https://goguma-rank.febrero0713.workers.dev` 改为 `http://20.18.11.64:8099/goguma`。验证：本地 `curl http://20.18.11.64:8099/goguma/board` 返回 200（约 37KB）；`/goguma/nope` 返回 404 `bad_route`。
>
> 部署本次改动时，`az vm run-command` 用 `--scripts @xxx.ps1` 传脚本（见下），并备份原文件为 `rank_relay.py.bak_goguma`。

### 改路由后的重启姿势（重要）

`Restart-ScheduledTask` **不会**杀掉计划任务派生的 `python.exe`，8099 仍被旧进程占着，改完等于没改。必须按端口找到 PID 强杀再起：

```powershell
Get-NetTCPConnection -State Listen -LocalPort 8099 -ErrorAction SilentlyContinue |
  ForEach-Object { Stop-Process -Id $_.OwningProcess -Force }
Start-Sleep 2
schtasks /End /TN LuppyaRelay
schtasks /Run /TN LuppyaRelay
```

> 另外：15KB 的整文件 base64 塞进 `az vm run-command --scripts "..."` 会报「命令行太长」（Windows 32767 字符上限）。要么 `--scripts @patch.ps1` 走文件，要么只做定点字符串替换（见 `deploy_patch.py`）。


## 已知限制

- 若 8099 日后被针对性封锁，需改为 TLS + 域名（届时可用免费域名 + Caddy 自动证书）。
- 日志里 PowerShell 会把 Python 的 stderr 记为 `NativeCommandError`，属噪音，不影响运行。
