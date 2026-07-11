#get the installed (stable) version
$installedPSVersion = $PSVersionTable.psversion.ToString()
 
#get the JSON data from github
$PSLatestStableVersionInfo = Invoke-RestMethod -Uri "https://aka.ms/pwsh-buildinfo-stable" -Method Get
 
#get the releasetag
$PSLatestStableReleaseTag = $PSLatestStableVersionInfo.ReleaseTag
 
#build the version sans the leading v
$PSLatestStableVersion = $PSLatestStableReleaseTag.Substring(1)
 
#test to see if github is newer
if ($PSLatestStableVersion -gt $installedPSVersion) {
     #github version is newer, build the download URL
     $macOSPowerShellASPKGDownloadURL = "https://github.com/PowerShell/PowerShell/releases/download/$PSLatestStableReleaseTag/powershell-$PSLatestStableVersion-osx-arm64.pkg"
 
     #build our download filename
     $macOSPowerShellASPKG = "powershell-$PSLatestStableVersion-osx-arm64.pkg"
 
     #now we download the file to /tmp
     Invoke-RestMethod -Uri $macOSPowerShellASPKGDownloadURL -Method Get -OutFile "/tmp/$macOSPowerShellASPKG"
}

#things to add: download family parameters (lts/stable/preview)...BUT, how will we work that with a different version that is running in the session? if we do that, do we just want to download without comparing to the current version? if running LTS, you'll almost always be older than the current version, but is that good or bad? In other words, does a version compare work for this module? Do we want an ALL option?

#CPU architecture params (arm64/x64) Or should this be done in the script automatically via uname -m or [System.Runtime.InteropServices.RuntimeInformation]::ProcessArchitecture (that last one may require .NET on the Mac)
#maybe default? We should have defaults because they're useful. Should the params be mandatory? If we autofill the cpu arch based on the machine its running on, how do we download the other version.

#we have to check for "bad parameters" since the params go in the URL

#param (
#        [Parameter(Mandatory=$true)]
#        [string]$Name = "DefaultName"
#    )

#$macInfoCPUArch = Invoke-Expression -Command "/usr/bin/uname -m"
#	if ($macInfoCPUArch -eq "x86_64") {
#		$macInfoCPUArch = "x64"
#	} else {
#		$macInfoCPUArch = "arm64
#	}