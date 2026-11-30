import base64
import pathlib

SRC = pathlib.Path(__file__).with_name("rank_relay.py")
src_bytes = SRC.read_bytes()
b64 = base64.b64encode(src_bytes).decode()

RUNNER = """$ErrorActionPreference = 'Continue'
$dir = 'C:\\luppya-relay'
Set-Location $dir
$py = 'C:\\Program Files\\Python311\\python.exe'
while ($true) {
  $ts = Get-Date -Format 'yyyy-MM-dd HH:mm:ss'
  Add-Content -Path "$dir\\relay.log" -Value "$ts start relay"
  & $py "$dir\\rank_relay.py" --host 0.0.0.0 --port 8099 2>> "$dir\\relay.log"
  $ts = Get-Date -Format 'yyyy-MM-dd HH:mm:ss'
  Add-Content -Path "$dir\\relay.log" -Value "$ts relay exited, restart in 5s"
  Start-Sleep -Seconds 5
}
"""
rb64 = base64.b64encode(RUNNER.encode("utf-8")).decode()

TEMPLATE = """$ErrorActionPreference = 'Stop'
$dir = 'C:\\luppya-relay'
New-Item -ItemType Directory -Force -Path $dir | Out-Null

[System.IO.File]::WriteAllBytes("$dir\\rank_relay.py", [Convert]::FromBase64String('__B64__'))
[System.IO.File]::WriteAllBytes("$dir\\run-relay.ps1", [Convert]::FromBase64String('__RB64__'))

Write-Output '=== files ==='
Get-ChildItem $dir | Select-Object Name,Length | Format-Table -AutoSize | Out-String

Write-Output '=== firewall ==='
Remove-NetFirewallRule -DisplayName 'LuppyaRelay8099' -ErrorAction SilentlyContinue
New-NetFirewallRule -DisplayName 'LuppyaRelay8099' -Direction Inbound -Protocol TCP -LocalPort 8099 -Action Allow -Profile Any | Out-Null
Write-Output 'firewall rule added'

Write-Output '=== scheduled task ==='
Unregister-ScheduledTask -TaskName 'LuppyaRelay' -Confirm:$false -ErrorAction SilentlyContinue
$act = New-ScheduledTaskAction -Execute 'powershell.exe' -Argument '-NoProfile -ExecutionPolicy Bypass -WindowStyle Hidden -File C:\\luppya-relay\\run-relay.ps1'
$trg = New-ScheduledTaskTrigger -AtStartup
$set = New-ScheduledTaskSettingsSet -AllowStartIfOnBatteries -DontStopIfGoingOnBatteries -ExecutionTimeLimit ([TimeSpan]::Zero)
$prn = New-ScheduledTaskPrincipal -UserId 'SYSTEM' -LogonType ServiceAccount -RunLevel Highest
Register-ScheduledTask -TaskName 'LuppyaRelay' -Action $act -Trigger $trg -Settings $set -Principal $prn -Force | Out-Null
Start-ScheduledTask -TaskName 'LuppyaRelay'
Start-Sleep -Seconds 6
Write-Output 'task started'

Write-Output '=== listen 8099 ==='
Get-NetTCPConnection -State Listen -LocalPort 8099 -ErrorAction SilentlyContinue | Select-Object LocalAddress,LocalPort,OwningProcess | Format-Table -AutoSize | Out-String

Write-Output '=== local test /board ==='
try {
  $r = Invoke-WebRequest -Uri 'http://127.0.0.1:8099/board' -TimeoutSec 20 -UseBasicParsing
  Write-Output ('HTTP ' + $r.StatusCode + ' len=' + $r.Content.Length)
} catch { Write-Output ('ERR ' + $_.Exception.Message) }

Write-Output '=== log tail ==='
if (Test-Path "$dir\\relay.log") { Get-Content "$dir\\relay.log" -Tail 8 }
"""

ps = TEMPLATE.replace("__B64__", b64).replace("__RB64__", rb64)
out = pathlib.Path(__file__).with_name("deploy_relay.ps1")
out.write_text(ps, encoding="utf-8")
print("wrote", out, len(ps), "bytes; src", len(src_bytes))
