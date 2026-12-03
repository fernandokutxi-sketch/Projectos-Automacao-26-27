# ==========================================
# MODULO: REDE
# ==========================================

function Get-NetworkInfo {

    $Adapters = Get-NetAdapter |
    Where-Object Status -eq "Up"

    foreach ($Adapter in $Adapters) {

        $IP = Get-NetIPAddress `
            -InterfaceIndex $Adapter.InterfaceIndex `
            -AddressFamily IPv4 `
            -ErrorAction SilentlyContinue |
        Where-Object {
            $_.IPAddress -notlike "169.254.*"
        }

        [PSCustomObject]@{

            Adapter     = $Adapter.Name

            Description = $Adapter.InterfaceDescription

            MACAddress  = $Adapter.MacAddress

            Status      = $Adapter.Status

            IPv4        = ($IP.IPAddress -join ", ")

        }
    }
}

Get-NetworkInfo
