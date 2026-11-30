Remove-Item C:/luppya-relay/relay_whack.json -ErrorAction SilentlyContinue
Remove-Item C:/luppya-relay/relay_names.json -ErrorAction SilentlyContinue
schtasks /End /TN LuppyaRelay | Out-Null
Start-Sleep -Seconds 3
schtasks /Run /TN LuppyaRelay
Start-Sleep -Seconds 6
try {
  $r = Invoke-WebRequest -UseBasicParsing -Uri 'http://127.0.0.1:8099/board' -TimeoutSec 25
  Write-Output "board: $($r.StatusCode)"
} catch { Write-Output "FAILED: $_" }
