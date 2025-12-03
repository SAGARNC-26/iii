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
$srtPort = 9000
if ($env:SRT_PORT) { $srtPort = [int]$env:SRT_PORT }
$srtPass = 'ChangeMeStrong16'
if ($env:SRT_PASS) { $srtPass = $env:SRT_PASS }
$device = 'Integrated Camera'
if ($env:DSHOW_DEVICE) { $device = $env:DSHOW_DEVICE }
Write-Host "[Server] Starting SRT (ENCRYPTED) on srt://0.0.0.0:$srtPort with passphrase"
& ffmpeg -hide_banner -loglevel warning -fflags nobuffer -f dshow -i "video=$device" -f mpegts "srt://0.0.0.0:$srtPort?listen=1&passphrase=$srtPass"
