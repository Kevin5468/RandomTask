$publicPath = Join-Path -Path $PSScriptRoot -ChildPath 'Public'
$privatePath = Join-Path -Path $PSScriptRoot -ChildPath 'Private'

# Lae abifunktsioonid (Private)
$privateFiles = Get-ChildItem -Path $privatePath -Filter '*.ps1'
foreach ($file in $privateFiles) {
    . $file.FullName
}

# Lae avalikud funktsioonid (Public)
$publicFiles = Get-ChildItem -Path $publicPath -Filter '*.ps1'
foreach ($file in $publicFiles) {
    . $file.FullName
}