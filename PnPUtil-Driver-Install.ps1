# PnPUtil-Driver-Install.ps1
#
# Function: PnPUtil-Driver-Install
#
# Contributors:  @theDXT
# Created: 2026-Dec-07
# Last Modified: 2026-Dec-07
# Version 1.0.0
#
# Script URI: https://github.com/thedxt/Install-Matrix
#
# Description:
#   Installs an inf driver with the PnPUtil.
#
# Parameters:
#   - inf <string>
#       The full path to the driver inf file.
#

function PnPUtil-Driver-Install {
    param (
        [string]$inf
    )
	
    try {
        PnPUtil.exe /add-driver $inf
    } catch {
        Write-output "Error installing driver: $_"
        Exit 1
    }

}
