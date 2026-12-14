$ErrorActionPreference = 'Stop'
$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'exe'
  url            = 'https://github.com/mhrgndz/diskmend-releases/releases/download/v1.0.30/DiskMend-Setup-x86-1.0.30.exe'
  checksum       = 'F5265109AE63D69F1A17AF47BFF2A9C9C79DE88B6D5C3EF699661023A9A07E0C'
  checksumType   = 'sha256'
  url64bit       = 'https://github.com/mhrgndz/diskmend-releases/releases/download/v1.0.30/DiskMend-Setup-1.0.30.exe'
  checksum64     = 'FCC1599A81DCFFE05515751F90B0FDC8BBD536A771CFD4C6BEB96459A933D532'
  checksumType64 = 'sha256'
  silentArgs     = '/S'
  validExitCodes = @(0)
}
Install-ChocolateyPackage @packageArgs
