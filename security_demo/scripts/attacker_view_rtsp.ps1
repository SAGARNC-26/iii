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
$server = $env:SERVER_IP
if (-not $server) { Write-Error '[Attacker] Set SERVER_IP in security_demo/.env'; exit 1 }
$rtspPort = 8554
if ($env:RTSP_PORT) { $rtspPort = [int]$env:RTSP_PORT }
$url = "rtsp://$($server):$($rtspPort)/live.sdp"
Write-Host "[Attacker] Opening $url"
ffplay -fflags nobuffer -rtsp_transport tcp $url
