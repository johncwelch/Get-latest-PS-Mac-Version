<#
	.SYNOPSIS
	This module makes it easier to download the latest version of PowerShell for macOS. You can download the LTS, Current, or Preview version. It also lets you download the Apple Silcon (arm64) or Intel (x64) versions
	
	.DESCRIPTION
	This module downloads the latest version of PowerShell for macOS

	Note that PowerShell is case insensitive, so the parameters are as well. If no parameters are specified the stable Apple Silicon version is downloaded. 
	
	The parameters are:
		-PSVersion or PowerShell Version. This accepts stable, lts, or preview, default is stable
		-CPUArch, or CPU architecture. This accepts x64 for intel or arm64 for Apple Silicon (M1/M2/A19/etc.)
	
	one, both, or no parameters can be used

	.INPUTS
	None, there's nothing you can pipe to this

	.OUTPUTS
	An installer package in /tmp

	.EXAMPLE
	Get-LatestPSMacVersion

	This grabs the latest current (not LTS or Preview) version of PowerShell for your computer's CPU architectures. On Intel, you get that version (x64), on Apple Silicon you get that version (arm64)

	.EXAMPLE
	Get-LatestPSMacVersion [-PSVersion stable/lts/preview]
	
	This grabs the specificed version.

	.EXAMPLE
	Get-LatestPSMacVersion [-CPUArch x64/arm64]
	
	This grabs the version for the specified CPU arch

	.LINK
	
#>