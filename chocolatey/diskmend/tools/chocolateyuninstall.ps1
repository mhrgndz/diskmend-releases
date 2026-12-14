$ErrorActionPreference = 'Stop'
# The installer is per-user (NSIS, no elevation): the app lives under the installing user's LOCALAPPDATA.
$exe = Join-Path $env:LOCALAPPDATA 'Programs\DiskMend\DiskMend.exe'
if (Test-Path $exe) {
  $p = Start-Process -FilePath $exe -ArgumentList '--uninstall' -Wait -PassThru
  if ($p.ExitCode -ne 0) { throw "DiskMend uninstaller exited with code $($p.ExitCode)" }
} else {
  Write-Warning 'DiskMend is not installed for this user; nothing to remove.'
}
