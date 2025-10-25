param(
    [Parameter(mandatory=$true)][ValidateScript ({Test-Path $_})][string] $PathCSV,
    [Parameter(mandatory=$true)][ValidateScript ({Test-Path $_})][string] $PathSource,
    [Parameter(mandatory=$true)][ValidateScript ({Test-Path $_})][string] $PathDestination,
    [string] $PhotoNumber
)

$Content = Import-Csv -Path $PathCSV -Delimiter ';'

foreach($line in $Content){
    Copy-Item -Path "$PathSource\$($line.SKU)_$PhotoNumber.*" -Destination "$PathDestination" 
    Write-Host $line.SKU

    if($PhotoNumber -ne ""){
        Copy-Item -Path "$PathSource\$($line.SKU)_$PhotoNumber.*" -Destination "$PathDestination"
    }
    
    else{
        Copy-Item -Path "$PathSource\$($line.SKU)_*.*" -Destination "$PathDestination" 
    }
}

Write-Host $PathCSV
Write-Host $PathSource
Write-Host $PathDestination