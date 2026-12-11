<#
  .SYNOPSIS
  Provide a list of battery details

  .DESCRIPTION
  This cmdlet will return a list of custom objects which represent each battery
  in the system.

  Battery details are collected from the BatteryStaticData,
  BatteryFullChargedCapacity and BatteryStatus classes in root\wmi and from
  the Win32_PortableBattery class. If Lenovo Commercial Vantage is installed,
  additional details are collected from the Lenovo_Battery class in
  root\Lenovo.

  .EXAMPLE
  $myBatteries = Get-LnvBatteryInfo

  .EXAMPLE
  Get-LnvBatteryInfo | Select-Object DeviceName, HealthPercent, ChargePercent

  .INPUTS
  None.

  .OUTPUTS
  Returns a generic list of objects with the following attributes:
    [string]$InstanceName
    [string]$DeviceName
    [Nullable[uint32]]$DesignedCapacity     (mWh)
    [string]$Manufacturer
    [Nullable[uint32]]$FullChargedCapacity  (mWh)
    [string]$Location
    [Nullable[uint32]]$DesignVoltage        (mV)
    [Nullable[uint32]]$RemainingCapacity    (mWh)
    [Nullable[bool]]$PowerOnline
    [Nullable[bool]]$Charging
    [Nullable[bool]]$Discharging
    [Nullable[uint32]]$Voltage              (mV)
    [Nullable[int]]$ChargeRate              (mW)
    [Nullable[int]]$DischargeRate           (mW)
    [Nullable[double]]$HealthPercent        (FullChargedCapacity / DesignedCapacity)
    [Nullable[double]]$ChargePercent        (RemainingCapacity / FullChargedCapacity)
    [string]$LCV_Adapter
    [string]$LCV_BarCode
    [string]$LCV_BatteryHealth
    [string]$LCV_Condition
    [string]$LCV_FirstUseDate
    [string]$LCV_FRUPartNumber
    [string]$LCV_ManufactureDate
    [string]$LCV_Temperature

  A property is $null when the value could not be read.

  .NOTES
  The LCV_* properties come from Lenovo Commercial Vantage and are only
  populated when Commercial Vantage is installed and the system has a single
  battery. Commercial Vantage records these values periodically rather than
  reading them live, so LCV_Temperature reflects Vantage's last reading. Use
  the other properties for current charge state and capacity.

  HealthPercent and ChargePercent are rounded to one decimal place.
#>

function Get-LnvBatteryInfo {
[CmdletBinding()]
param()

class LnvBattery {
    [string]$InstanceName
    [string]$DeviceName
    [Nullable[uint32]]$DesignedCapacity
    [string]$Manufacturer
    [Nullable[uint32]]$FullChargedCapacity
    [string]$Location
    [Nullable[uint32]]$DesignVoltage
    [Nullable[uint32]]$RemainingCapacity
    [Nullable[bool]]$PowerOnline
    [Nullable[bool]]$Charging
    [Nullable[bool]]$Discharging
    [Nullable[uint32]]$Voltage
    [Nullable[int]]$ChargeRate
    [Nullable[int]]$DischargeRate
    [Nullable[double]]$HealthPercent
    [Nullable[double]]$ChargePercent
    [string]$LCV_Adapter
    [string]$LCV_BarCode
    [string]$LCV_BatteryHealth
    [string]$LCV_Condition
    [string]$LCV_FirstUseDate
    [string]$LCV_FRUPartNumber
    [string]$LCV_ManufactureDate
    [string]$LCV_Temperature
}

$myLnvBatteries = New-Object 'System.Collections.Generic.List[LnvBattery]'

try {
    # Using Get-WmiObject because Get-CimInstance does not work with this particular class
    $batteries = Get-WmiObject -Class 'BatteryStaticData' -Namespace 'root\wmi' -ErrorAction Stop
    foreach ( $battery in $batteries) {
        $thisBattery = [LnvBattery]::new()
        $thisBattery.InstanceName = $battery.InstanceName
        $thisBattery.DeviceName = $battery.DeviceName
        $thisBattery.DesignedCapacity = $battery.DesignedCapacity
        $thisBattery.Manufacturer = $battery.ManufactureName
        $myLnvBatteries.Add($thisBattery)
    }
} catch {
    Write-Warning -Message 'Unable to read the BatteryStaticData class from root\wmi; device may not have a battery.'
    return
    #return no results, must be able to identify each battery in order to proceed
}

try {
    $batCaps = Get-CimInstance 'BatteryFullChargedCapacity' -Namespace 'root\wmi' -ErrorAction Stop
    foreach ($battery in $batCaps) {
        foreach ($thisbattery in $myLnvBatteries) {
            if ($battery.InstanceName -eq $thisbattery.InstanceName) {
                $thisbattery.FullChargedCapacity = $battery.FullChargedCapacity
            }
        }
    }
} catch {
    Write-Warning -Message 'Unable to read the BatteryFullChargedCapacity class from root\wmi.'
    # continue attempting to collect other battery details
}

try {
    $batteries = Get-CimInstance 'Win32_PortableBattery' -ErrorAction Stop
    foreach ($battery in $batteries) {
        foreach ($thisbattery in $myLnvBatteries) {
            if ($battery.Name -eq $thisbattery.DeviceName) {
                $thisbattery.Location = $battery.Location
                $thisbattery.DesignVoltage = $battery.DesignVoltage
            }
        }
    }
} catch {
    Write-Warning -Message 'Unable to read the Win32_PortableBattery class.'
    # continue attempting to collect other battery details
}

try {
    $batteries = Get-CimInstance 'BatteryStatus' -Namespace 'root\wmi' -ErrorAction Stop
    foreach ($battery in $batteries) {
        foreach ($thisbattery in $myLnvBatteries) {
            if ($battery.InstanceName -eq $thisbattery.InstanceName) {
                $thisbattery.RemainingCapacity = $battery.RemainingCapacity
                $thisbattery.PowerOnline = $battery.PowerOnline
                $thisbattery.Charging = $battery.Charging
                $thisbattery.Discharging = $battery.Discharging
                $thisbattery.Voltage = $battery.Voltage
                $thisbattery.ChargeRate = $battery.ChargeRate
                $thisbattery.DischargeRate = $battery.DischargeRate
            }
        }
    }
}
catch {
    Write-Warning -Message 'Unable to read the BatteryStatus class from root\wmi.'
}

try {
    $LCV_Battery = Get-CimInstance 'Lenovo_Battery' -Namespace 'root\Lenovo' -ErrorAction Stop
    # only support single battery configurations as there is no way to correlate with the other battery details already collected
    # Only values that change rarely are used; Vantage does not refresh this class in real time
    if ($myLnvBatteries.Count -eq 1) {
        $myLnvBatteries[0].LCV_Adapter = $LCV_Battery.Adapter
        $myLnvBatteries[0].LCV_BarCode = $LCV_Battery.BarCode
        $myLnvBatteries[0].LCV_BatteryHealth = $LCV_Battery.BatteryHealth
        $myLnvBatteries[0].LCV_Condition = $LCV_Battery.Condition
        $myLnvBatteries[0].LCV_FirstUseDate = $LCV_Battery.FirstUseDate
        $myLnvBatteries[0].LCV_FRUPartNumber = $LCV_Battery.FRUPartNumber
        $myLnvBatteries[0].LCV_ManufactureDate = $LCV_Battery.ManufactureDate
        $myLnvBatteries[0].LCV_Temperature = $LCV_Battery.Temperature
    }
}
catch {
    # Commercial Vantage not being installed is normal, so this is not a warning
    Write-Verbose -Message 'Commercial Vantage battery data not found in WMI.'
}

foreach ($thisbattery in $myLnvBatteries) {
    if ($thisbattery.DesignedCapacity -and $null -ne $thisbattery.FullChargedCapacity) {
        $thisbattery.HealthPercent = [math]::Round(($thisbattery.FullChargedCapacity / $thisbattery.DesignedCapacity) * 100, 1)
    }
    if ($thisbattery.FullChargedCapacity -and $null -ne $thisbattery.RemainingCapacity) {
        $thisbattery.ChargePercent = [math]::Round(($thisbattery.RemainingCapacity / $thisbattery.FullChargedCapacity) * 100, 1)
    }
}

return $myLnvBatteries
}

# SIG # Begin signature block
