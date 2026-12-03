$ErrorActionPreference = 'Stop'
$toolsDir   = "$(Split-Path -parent $MyInvocation.MyCommand.Definition)"
$version	= '6.8.2'
$url		= "https://dl.duosecurity.com/duoauthproxy-6.8.2.exe"

$packageArgs = @{
  packageName   = $env:ChocolateyPackageName
  unzipLocation = $toolsDir
  fileType      = 'exe'
  url           = $url

  softwareName  = 'Duo Security Authentication Proxy*'

  checksum      = '753911e9f213f0067a91be82f07f1900e22827cd3072fecdf384fc691e522f7f'
  checksumType  = 'sha256'

  silentArgs    = "/S"
  validExitCodes= @(0, 3010, 1641)
}

$OSVersion = [System.Environment]::OSVersion.Version
$RequiredMajorVersion = 10
$RequiredMinorVersion = 0
$RequiredBuildVersion = 14393

function Test-DuoAuthProxySupportedOS {
	param(
		[Parameter(Mandatory = $true)]
		[version] $Version
	)

	return -not (
		$Version.Major -lt $RequiredMajorVersion -or
		($Version.Major -eq $RequiredMajorVersion -and $Version.Minor -lt $RequiredMinorVersion) -or
		($Version.Major -eq $RequiredMajorVersion -and $Version.Minor -eq $RequiredMinorVersion -and $Version.Build -lt $RequiredBuildVersion)
	)
}

if ( -not (Test-DuoAuthProxySupportedOS -Version $OSVersion) )
	{
	Write-Error "This package requires Windows version $RequiredMajorVersion.$RequiredMinorVersion.$RequiredBuildVersion or higher."
	throw "Unsupported operating system version."
}
else {
	Install-ChocolateyPackage @packageArgs
}
