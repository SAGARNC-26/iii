$ErrorActionPreference = 'Stop'
$BaseDir = Split-Path -Parent $PSScriptRoot
function Import-DotEnv($Path) {
  if (Test-Path $Path) {
    Get-Content $Path | ForEach-Object {
      $line = $_.Trim()
      if ($line -and -not $line.StartsWith('#')) {
        $kv = $line -split '=', 2
        if ($kv.Count -eq 2) { [Environment]::SetEnvironmentVariable($kv[0].Trim(), $kv[1].Trim()) }
      }
    }
  }
}
$envPath = Join-Path $BaseDir '.env'
Import-DotEnv $envPath
$rtspPort = 8554
if ($env:RTSP_PORT) { $rtspPort = [int]$env:RTSP_PORT }
$device = 'Integrated Camera'
if ($env:DSHOW_DEVICE) { $device = $env:DSHOW_DEVICE }
Write-Host "[Server] Starting UNENCRYPTED RTSP from device '$device' on rtsp://0.0.0.0:$rtspPort/live.sdp"
ffmpeg -hide_banner -loglevel warning -fflags nobuffer -f dshow -i "video=$device" -c copy -f rtsp "rtsp://0.0.0.0:$rtspPort/live.sdp?listen=1"
