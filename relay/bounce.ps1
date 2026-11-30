schtasks /End /TN LuppyaRelay 2>$null
Start-Sleep -Seconds 3
taskkill /F /IM python.exe /FI "WINDOWTITLE eq *" 2>$null
Start-Sleep -Seconds 2
schtasks /Run /TN LuppyaRelay
Start-Sleep -Seconds 6
try {
  $r = Invoke-WebRequest -UseBasicParsing -Uri 'http://127.0.0.1:8099/board' -TimeoutSec 25
  Write-Output "board status: $($r.StatusCode) len=$($r.Content.Length)"
  Write-Output "has whack: $($r.Content.Contains('whack'))"
} catch { Write-Output "FAILED: $_" }
