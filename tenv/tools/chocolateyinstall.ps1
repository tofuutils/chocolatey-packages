$ErrorActionPreference = 'Stop'

$url = 'https://github.com/tofuutils/tenv/releases/download/v4.17.0/tenv_v4.17.0_Windows_i386.zip'
$url64 = 'https://github.com/tofuutils/tenv/releases/download/v4.17.0/tenv_v4.17.0_Windows_x86_64.zip'
$checksum = '2fba0fde9c046f4bbc7069e5a7987659a523247a5f25cb0cc35b011c936fd00f'
$checksum64 = '622ac271bdf4f7cfc09a8011ccdbb44f7a35884d44f9e5efbbf39ac81ada365e'

$unzipLocation = Split-Path -Parent $MyInvocation.MyCommand.Definition

$packageParams = @{
  PackageName   = "tenv"
  UnzipLocation = $unzipLocation
  Url           = $url
  Url64         = $url64
  Checksum      = $checksum
  Checksum64    = $checksum64
  ChecksumType  = 'sha256'
}

Install-ChocolateyZipPackage @packageParams
