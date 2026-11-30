# -*- coding: utf-8 -*-
"""把 v2 中继推到 Azure wt-win,并重启计划任务。"""
import base64
import json
import pathlib
import subprocess

SRC = pathlib.Path(__file__).with_name("rank_relay.py")
b64 = base64.b64encode(SRC.read_bytes()).decode()

PS = """$ErrorActionPreference = 'Stop'
$dir = 'C:\\luppya-relay'
[System.IO.File]::WriteAllBytes("$dir\\rank_relay.py", [Convert]::FromBase64String('__B64__'))
Write-Output 'file written'
Restart-ScheduledTask -TaskName 'LuppyaRelay'
Start-Sleep -Seconds 5
Write-Output '=== listen ==='
(Get-NetTCPConnection -State Listen -LocalPort 8099 -ErrorAction SilentlyContinue) -ne $null
Write-Output '=== selftest ==='
try {
  $r = Invoke-WebRequest -UseBasicParsing -Uri 'http://127.0.0.1:8099/board' -TimeoutSec 20
  Write-Output "board status: $($r.StatusCode) len=$($r.Content.Length)"
} catch { Write-Output "board FAILED: $_" }
""".replace("__B64__", b64)

cmd = [
    r"C:\Program Files\Microsoft SDKs\Azure\CLI2\wbin\az.cmd",
    "vm", "run-command", "invoke", "-g", "WTWIN-RG", "-n", "wt-win",
    "--command-id", "RunPowerShellScript",
    "--scripts", PS,
]
r = subprocess.run(cmd, capture_output=True, text=True, encoding="utf-8",
                   errors="replace", timeout=600)
print(r.stdout[-3000:] if r.stdout else "")
if r.returncode != 0:
    print("STDERR:", (r.stderr or "")[-2000:])
    raise SystemExit("az failed")
