function Get-TaskData {
    param (
        [Parameter(Mandatory=$true)]
        [string]$Path
    )

    if (-not (Test-Path -Path $Path)) {
        Write-Error "Andmefaili ei leitud: $Path"
        return $null
    }

    try {
        $jsonContent = Get-Content -Path $Path -Raw -Encoding UTF8
        $data = ConvertFrom-Json -InputObject $jsonContent
        return $data
    } catch {
        Write-Error "Viga JSON faili lugemisel: $_"
        return $null
    }
}