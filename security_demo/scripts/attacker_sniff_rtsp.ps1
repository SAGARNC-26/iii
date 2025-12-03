$ErrorActionPreference = 'Stop'
$BaseDir = Split-Path -Parent $PSScriptRoot
Import-Module Microsoft.PowerShell.Management | Out-Null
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
$iface = $env:IFACE
if (-not $iface) { Write-Error '[Attacker] Set IFACE in security_demo/.env'; exit 1 }
${outDir} = Join-Path $BaseDir 'output'
New-Item -ItemType Directory -Force -Path ${outDir} | Out-Null
$OutFile = Join-Path ${outDir} 'sniff_plain.txt'
Write-Host "[Attacker] Sniffing RTSP methods on iface $iface (writing to $OutFile)"
tshark -i "$iface" -Y "rtsp" -T fields -e rtsp.request.method | Tee-Object -FilePath $OutFile
