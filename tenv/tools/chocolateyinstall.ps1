$ErrorActionPreference = 'Stop'

$url = 'https://github.com/tofuutils/tenv/releases/download/v4.18.0/tenv_v4.18.0_Windows_i386.zip'
$url64 = 'https://github.com/tofuutils/tenv/releases/download/v4.18.0/tenv_v4.18.0_Windows_x86_64.zip'
$checksum = 'c22a159bc48cbcb576f0d79dd61af91345e3985ad13d85009f0261c7f66fa3c8'
$checksum64 = '937487d8d645af3933b6aeabfa4b68f458dba541fd104622799d090d2a40038f'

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
