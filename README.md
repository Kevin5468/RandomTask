# RandomTask PowerShell Moodul

RandomTask on PowerShell moodul (toetab PS 5.1 ja PS 7), mis loeb etteantud JSON failist programmeerimisülesandeid ja tagastab sulle lahendamiseks juhuslikke väljakutseid.

## Paigaldamine

Kopeeri kogu `RandomTask` kaust oma PowerShelli moodulite kausta:
- **PS 5.1:** `~\Documents\WindowsPowerShell\Modules\`
- **PS 7:** `~\Documents\PowerShell\Modules\`

## Kasutamine

Impordi moodul:
`Import-Module RandomTask`

**1. Küsi üks suvaline ülesanne:**
`Get-RandomTask`

**2. Küsi ülesanne kindla teemaga ja kuva ilusa tekstina koos vihjega:**
`Get-RandomTask -Topic "OOP" -AsText -IncludeHint`

**3. Küsi 3 kergemat ülesannet:**
`Get-RandomTask -MaxDifficulty 2 -Count 3`