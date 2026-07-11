# Get-latest-PS-Mac-Version  

## Forward
Many thanks to all the attendees of my "Make Your Own PowerShell Module" session at the 2026 PSU MacAdmins conference. They were the reason I thought of doing this module at all, and it was a really fun group to teach.

## Overview
This module allows you to download the latest version of PowerShell for macOS from Microsoft's repository.  
  
You can specify version as lts, preview, or stable. If no version is provided, the default is stable  
  
You can also specify CPU architecture as x64 or arm64. If no architecture is provided, the arch is derived by uname -m  
  
The installers are downloaded as packages, and saved into /tmp

## Examples  
  
Get-LatestPSMacVersion: This grabs the latest stable (not LTS or Preview) version of PowerShell for your computer's CPU architectures.
On Intel, you get that version (x64), on Apple Silicon you get that version (arm64)  
  
Get-LatestPSMacVersion \[-PSVersion stable/lts/preview\]: This grabs the specificed version for your computer's CPU architecture  
  
Get-LatestPSMacVersion \[-CPUArch x64/arm64\]:  This grabs the stable version for the specified CPU architecture
  
Get-LatestPSMacVersion \[-PSVersion all\]: This gets all three versions of Powershell (LTS, Stable, and Preview) for your computer's CPU architecture  
  
Get-LatestPSMacVersion \[-PSVersion all\] \[-CPUArch x64/arm64\]: This gets all three versions of Powershell (LTS, Stable, and Preview) for the specified CPU architecture  
  
Get-LatestPSMacVersion \[-PSVersion lts/stable/preview\] \[-CPUArch all\]: This gets the specified versions of Powershell (LTS, Stable, or Preview) for both x64 and arm64  
  
Get-LatestPSMacVersion \[-PSVersion all\] \[-CPUArch all\]: This gets all three versions of Powershell (LTS, Stable, and Preview) for both x64 and arm64  