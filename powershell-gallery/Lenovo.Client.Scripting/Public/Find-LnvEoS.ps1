<#
  .SYNOPSIS
  Returns the End of Support date for a specified machine type.

  .DESCRIPTION
  Looks up the specified machine type in the Lenovo product dates data
  (https://cdrt.github.io/api/lnv-dates.json) and returns the published
  End of Support date for it.

  If no machine type is specified, the machine type of the running system
  is detected, provided the system is a Lenovo device.

  .PARAMETER MachineType
  The four-character Machine Type to search for (e.g., "21Q8"). Optional.
  If omitted, the machine type of the running Lenovo system is used.

  .EXAMPLE
  Find-LnvEoS

  .EXAMPLE
  Find-LnvEoS -MachineType 20WN

  .EXAMPLE
  Find-LnvEoS 21YC

  .EXAMPLE
  (Find-LnvEoS -MachineType 20WN).EndOfSupportDate

  .INPUTS
  None.

  .OUTPUTS
  An object consisting of "Model", "MachineType", "Platform", "LastOrderDate"
  and "EndOfSupportDate" properties. The date properties are [datetime] values.
#>
function Find-LnvEoS
{
    param (
        [ValidateLength(4, 4)]
        [parameter(position = 0, Mandatory = $false, helpMessage = 'Enter the four-character Machine Type')]
        [String] $MachineType
    )

    $url = 'https://cdrt.github.io/api/lnv-dates.json'

    if ([string]::IsNullOrWhiteSpace($MachineType))
    {
        try
        {
            $computer = Get-CimInstance -ClassName 'Win32_ComputerSystemProduct' -Namespace 'root/cimv2' -ErrorAction Stop
        }
        catch
        {
            Write-Error "Unable to query Win32_ComputerSystemProduct: $_"
            return
        }

        if ($computer.Vendor -notmatch '^\s*lenovo\s*$')
        {
            Write-Warning "This system is not a Lenovo device (vendor: '$($computer.Vendor)'). Specify -MachineType to look up a Lenovo machine type."
            return
        }

        if ([string]::IsNullOrWhiteSpace($computer.Name) -or $computer.Name.Trim().Length -lt 4)
        {
            Write-Error "Unable to determine the machine type from Win32_ComputerSystemProduct Name value '$($computer.Name)'."
            return
        }

        $MachineType = $computer.Name.Trim().Substring(0, 4)
    }

    $MachineType = $MachineType.ToUpper()

    try
    {
        $dates = Invoke-RestMethod -Uri $url -UseBasicParsing -ErrorAction Stop
    }
    catch
    {
        Write-Error "Failed to download the product dates data from '$url': $_"
        return
    }

    # "Machine Types" is a comma separated string, e.g. "20ED, 20EE"
    $entries = @($dates | Where-Object {
            $types = "$($_.'Machine Types')" -split ',' | ForEach-Object { $_.Trim().ToUpper() }
            $types -contains $MachineType
        })

    if ($entries.Count -eq 0)
    {
        Write-Warning "Machine type '$MachineType' was not found in the product dates data."
        return
    }

    $culture = [System.Globalization.CultureInfo]::InvariantCulture
    $formats = [string[]]@('M/d/yyyy', 'MM/dd/yyyy')

    foreach ($entry in $entries)
    {
        $eosText = "$($entry.'End of Support Date')".Trim()
        $eos = [datetime]::MinValue

        if ([string]::IsNullOrEmpty($eosText))
        {
            Write-Warning "No End of Support Date is available for $($entry.Model) ($MachineType)."
            continue
        }

        if (-not [datetime]::TryParseExact($eosText, $formats, $culture, [System.Globalization.DateTimeStyles]::None, [ref]$eos))
        {
            Write-Warning "Unable to parse End of Support Date '$eosText' for $($entry.Model) ($MachineType)."
            continue
        }

        # Last Order Date is informational only; leave it empty if missing or unparsable
        $lod = [datetime]::MinValue
        $lodValue = $null
        if ([datetime]::TryParseExact("$($entry.'Last Order Date')".Trim(), $formats, $culture, [System.Globalization.DateTimeStyles]::None, [ref]$lod))
        {
            $lodValue = $lod
        }

        [PSCustomObject]@{
            Model            = $entry.Model
            MachineType      = $MachineType
            Platform         = $entry.Platform
            LastOrderDate    = $lodValue
            EndOfSupportDate = $eos
        }
    }
}

# SIG # Begin signature block
