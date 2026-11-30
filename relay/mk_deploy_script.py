# -*- coding: utf-8 -*-
"""生成 deploy_script.ps1（内嵌 v2 中继的 base64）。"""
import base64
import pathlib

SRC = pathlib.Path(__file__).with_name("rank_relay.py")
b64 = base64.b64encode(SRC.read_bytes()).decode()

PS = """$ErrorActionPreference = 'Stop'
$dir = 'C:\\luppya-relay'
[System.IO.File]::WriteAllBytes("$dir\\rank_relay.py", [Convert]::FromBase64String('__B64__'))
Write-Output 'file written'
Restart-ScheduledTask -TaskName 'LuppyaRelay'
Start-Sleep -Seconds 5
Write-Output '=== listen ==='
@(Get-NetTCPConnection -State Listen -LocalPort 8099 -ErrorAction SilentlyContinue).Count
Write-Output '=== selftest ==='
try {
  $r = Invoke-WebRequest -UseBasicParsing -Uri 'http://127.0.0.1:8099/board' -TimeoutSec 20
  Write-Output "board status: $($r.StatusCode) len=$($r.Content.Length)"
} catch { Write-Output "board FAILED: $_" }
""".replace("__B64__", b64)

out = pathlib.Path(__file__).with_name("deploy_script.ps1")
out.write_text(PS, encoding="utf-8-sig")
print("written", out, len(PS))
