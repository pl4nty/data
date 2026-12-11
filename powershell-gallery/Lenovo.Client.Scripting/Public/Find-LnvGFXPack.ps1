<#
  .SYNOPSIS
  Returns details about the available GFX packs for a specified machine type.

  .DESCRIPTION
  Returns a list of the available GFX packs for the machine type specified
  which includes the OS and the OS build version, brand, date, CRC of the pack, and the
  URL to the package executable. The OS will be "win11" and the OS
  build version will be the four character designator like "24H2" or "25H2".

  .PARAMETER MachineType
  The four-character Machine Type to search for (e.g., "21Q8").

  .PARAMETER Latest
  Switch to return only the latest GFX pack.

  .EXAMPLE
  Find-LnvGFXPack -MachineType 21Q8

  .EXAMPLE
  Find-LnvGFXPack 21Q8

  .EXAMPLE
  Find-LnvGFXPack -MachineType "21Q8" -Latest

  .EXAMPLE
  $url = (Find-LnvGFXPack -MachineType 21Q8 | Where-Object { (($_.OS -eq 'win11') -and ($_.version -eq '25H2')) }).'#text'

  .INPUTS
  None.

  .OUTPUTS
  An object consisting of "os", "version", "brand", "date", "crc", "#text" elements where
  "#text" represents the URL to the package executable file.

  .NOTES
  The Where-Object cmdlet can be used to filter on OS and version to return
  just one URL. The URL is in the '#text' field of the returned object.
#>
function Find-LnvGFXPack
{
    param (
        [ValidateLength(4, 4)]
        [parameter(position = 0, Mandatory = $true, helpMessage = 'Enter the four-character Machine Type')]
        [String] $MachineType,

        [Parameter(Mandatory = $false, HelpMessage = 'Switch to return only the latest graphics driver pack.')]
        [switch]$Latest
    )

    $MachineType = $MachineType.ToUpper()

    try
    {
        # Attempt to retrieve the catalog
        [xml]$catalog = Get-LnvDATCatalog
    }
    catch
    {
        Write-Error "Failed to load the driver pack catalog: $_"
        return
    }

    try
    {
        # Find the model node corresponding to the given MachineType
        $node = $catalog.ModelList.Model | Where-Object { $_.Types.Type -eq $MachineType }
        if (-not $node)
        {
            Write-Warning "Machine type '$MachineType' was not found in the catalog."
            return
        }

        # If GFX packs exist, return them or return the latest, if requested
        $gfxPacks = $node.GFX
        if ($null -eq $gfxPacks)
        {
            Write-Warning "No GFX packs found for machine type '$MachineType'."
            return
        }

        if ($Latest)
        {
            # Return only the latest GFX pack
            return $gfxPacks | Select-Object -Last 1
        }
        else
        {
            # Return all GFX packs for the machine type
            return $gfxPacks
        }
    }
    catch
    {
        Write-Error "An error occurred while retrieving GFX packs: $_"
        throw
    }
}

# SIG # Begin signature block
