function Get-RandomTask {
    <#
    .SYNOPSIS
    Tagastab juhusliku(d) ülesande(d) JSON failist.

    .DESCRIPTION
    Get-RandomTask loeb andmed JSON failist, rakendab valikulisi teema ja raskusastme filtreid ning tagastab soovitud arvu juhuslikke ülesandeid. Võimaldab väljundit kuvada nii objektina kui ka loetava tekstina.

    .PARAMETER Topic
    Filtreerib ülesanded teema järgi. Lubatud: loops, functions, strings, files, OOP, arrays, objects.

    .PARAMETER MinDifficulty
    Minimaalne raskusaste (1-5). Vaikimisi 1.

    .PARAMETER MaxDifficulty
    Maksimaalne raskusaste (1-5). Vaikimisi 5.

    .PARAMETER Count
    Mitu juhuslikku ülesannet tagastada. Vaikimisi 1.

    .PARAMETER IncludeHint
    Kui lisatud, kuvatakse ka vihjet (kasulik tekstiväljundi puhul).

    .PARAMETER AsText
    Kui lisatud, tagastab objekti asemel ilusa ja loetava teksti.

    .EXAMPLE
    Get-RandomTask
    Tagastab ühe juhusliku ülesande objektina.

    .EXAMPLE
    Get-RandomTask -Topic "OOP" -Count 1 -AsText -IncludeHint
    Tagastab OOP teemalist ülesande tekstina koos vihjega.
    #>
    [CmdletBinding()]
    param (
        [ValidateSet('loops', 'functions', 'strings', 'files', 'OOP', 'arrays', 'objects')]
        [string]$Topic,

        [ValidateRange(1,5)]
        [int]$MinDifficulty = 1,

        [ValidateRange(1,5)]
        [int]$MaxDifficulty = 5,

        [ValidateRange(1,100)]
        [int]$Count = 1,

        [switch]$IncludeHint,
        [switch]$AsText,

        # Vaikimisi otsib JSON faili mooduli Data kaustast
        [string]$Path = "$PSScriptRoot\..\Data\tasks.json"
    )

    # 1. Loe ja ühtlusta andmed
    $rawData = Get-TaskData -Path $Path
    if (-not $rawData) { return }
    $tasks = $rawData | Normalize-Task

    # 2. Filtreeri
    if ($PSBoundParameters.ContainsKey('Topic')) {
        $tasks = $tasks | Where-Object { $_.Topic -eq $Topic }
    }
    
    $tasks = $tasks | Where-Object { 
        $_.Difficulty -ge $MinDifficulty -and 
        $_.Difficulty -le $MaxDifficulty 
    }

    if (-not $tasks) {
        Write-Warning "Ühtegi ülesannet ei leitud antud kriteeriumitega!"
        return
    }

    # 3. Vali juhuslikud
    $randomTasks = $tasks | Get-Random -Count $Count

    # 4. Vorminda väljund
    if ($AsText) {
        foreach ($t in $randomTasks) {
            $output =  "====================================`n"
            $output += "ÜLESANNE [$($t.Id)]: $($t.Title)`n"
            $output += "Teema: $($t.Topic) | Raskusaste: $($t.Difficulty)/5 | Aeg: ~$($t.EstimatedTimeMin) min`n"
            $output += "Autor: $($t.Author)`n"
            $output += "------------------------------------`n"
            $output += "$($t.Task)`n"
            
            if ($t.OutputExample) {
                $output += "`nNäide:`n$($t.OutputExample)`n"
            }
            if ($IncludeHint -and $t.Hint) {
                $output += "`nVIHJE: $($t.Hint)`n"
            }
            $output += "====================================`n"
            Write-Output $output
        }
    } else {
        # Kui objekti tagastame ja vihjet ei soovi, eemaldame selle omaduse
        if (-not $IncludeHint) {
            $randomTasks | Select-Object * -ExcludeProperty Hint
        } else {
            $randomTasks
        }
    }
}