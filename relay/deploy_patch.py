# -*- coding: utf-8 -*-
"""定点修补远端 rank_relay.py 的 ALLOWED_PATHS（避免整文件 base64 超命令行长度），
然后杀 8099 监听进程并重跑计划任务，最后自检 /boss_week。
"""
import secrets
import subprocess

dev = secrets.token_hex(16)

PS = """$ErrorActionPreference = 'Continue'
$p = 'C:\\luppya-relay\\rank_relay.py'
$t = [System.IO.File]::ReadAllText($p)
$from = '"/boss_claim", "/fix", "/fix_done",'
$to   = '"/boss_claim", "/boss_claim_all", "/boss_week", "/fix", "/fix_done", "/icon", "/bar",'
if ($t.Contains($from)) {
  $t = $t.Replace($from, $to)
  [System.IO.File]::WriteAllText($p, $t, (New-Object System.Text.UTF8Encoding($false)))
  Write-Output 'patched'
} elseif ($t.Contains('/boss_week')) {
  Write-Output 'already patched'
} else {
  Write-Output 'PATTERN NOT FOUND'
}

Get-NetTCPConnection -State Listen -LocalPort 8099 -ErrorAction SilentlyContinue | ForEach-Object {
  Write-Output ("kill " + $_.OwningProcess)
  Stop-Process -Id $_.OwningProcess -Force -ErrorAction SilentlyContinue
}
Start-Sleep -Seconds 2
schtasks /End /TN LuppyaRelay 2>$null | Out-Null
schtasks /Run /TN LuppyaRelay | Out-Null
Start-Sleep -Seconds 7
$l = Get-NetTCPConnection -State Listen -LocalPort 8099 -ErrorAction SilentlyContinue
Write-Output ("listening=" + ($l -ne $null))
try {
  $w = Invoke-WebRequest -UseBasicParsing -Uri 'http://127.0.0.1:8099/boss_week?device=__DEV__' -TimeoutSec 25
  Write-Output ("boss_week: " + $w.StatusCode + " len=" + $w.Content.Length)
} catch { Write-Output ("boss_week FAILED: " + $_) }
""".replace("__DEV__", dev)

cmd = [
    r"C:\Program Files\Microsoft SDKs\Azure\CLI2\wbin\az.cmd",
    "vm", "run-command", "invoke", "-g", "WTWIN-RG", "-n", "wt-win",
    "--command-id", "RunPowerShellScript",
    "--scripts", PS,
]
r = subprocess.run(cmd, capture_output=True, text=True, encoding="utf-8",
                   errors="replace", timeout=900)
print(r.stdout[-4000:] if r.stdout else "")
if r.returncode != 0:
    print("STDERR:", (r.stderr or "")[-2000:])
    raise SystemExit("az failed")
