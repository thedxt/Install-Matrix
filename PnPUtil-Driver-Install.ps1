# PnPUtil-Driver-Install.ps1
#
# Function: PnPUtil-Driver-Install
#
# Contributors:  @theDXT
# Created: 2026-Dec-07
# Last Modified: 2026-Dec-08
# Version 1.0.1
#
# Script URI: https://github.com/thedxt/Install-Matrix
#
# Description:
#   Installs an inf driver with the PnPUtil.
#
# Parameters:
#   - infArgs <string>
#       the arguments to install the PnPUtil driver including the path
#
# NOTE if using this with Intune Win32 package C:\Windows\System32\pnputil.exe to C:\Windows\SysNative\pnputil.exe

function PnPUtil-Driver-Install {
    param (
        [string]$infArgs
    )
	
    try {
        Start-Process C:\Windows\System32\pnputil.exe -ArgumentList $infArgs -wait
    } catch {
        Write-output "Error installing driver: $_"
        Exit 1
    }

}
