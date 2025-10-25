param(
    [Parameter(mandatory=$true)][ValidateScript ({Test-Path $_})][string] $PathCSV,
    [Parameter(mandatory=$true)][ValidateScript ({Test-Path $_})][string] $PathSource,
    [Parameter(mandatory=$true)][string] $PhotoNumber,
    [Parameter(mandatory=$true)][bool] $SafeMode = $true # Will copy files to a temporary folder before removing them if $SafeMode = $true
)

$Content = Import-Csv -Path $PathCSV -Delimiter ';'


foreach ($line in $Content){
    
    if ($SafeMode -eq $true){
        
        
        if ((Test-Path "$env:TEMP\DeletePhotosFromCSV (SAFEMODE)") -eq $false){ # Crée le dossier de backup s'il n'existe pas
            New-Item -Path "$env:TEMP" -Name "DeletePhotosFromCSV (SAFEMODE)" -ItemType "Directory" -ErrorAction "SilentlyContinue" | Out-Null
        }
        
        
        if($PhotoNumber -ne ""){
            Copy-Item -Path "$PathSource\$($line.SKU)_$PhotoNumber.*" -Destination "$env:TEMP\DeletePhotosFromCSV (SAFEMODE)"
            Remove-Item -Path "$PathSource\$($line.SKU)_$PhotoNumber.*" 
            Write-Host "File $($line.SKU)_$PhotoNumber has been deleted. A copy can be found at $env:TEMP"
        }
    
        else{
            Copy-Item -Path "$PathSource\$($line.SKU)_*.*" -Destination "$env:TEMP\DeletePhotosFromCSV (SAFEMODE)"
            Remove-Item -Path "$PathSource\$($line.SKU)_*.*" 
            Write-Host "All files named $($line.SKU) have been deleted. A copy of each can be found at $env:TEMP"
        }
    }
    
    elseif ($SafeMode -eq $false){
        if($PhotoNumber -ne ""){
            Remove-Item -Path "$PathSource\$($line.SKU)_$PhotoNumber.*" 
            Write-Host  "File $($line.SKU)_$PhotoNumber has been deleted."
        }
    
        else{
            Remove-Item -Path "$PathSource\$($line.SKU)_*.*" 
            Write-Host  "All files named $($line.SKU) have been deleted."
        }
    }
    
    else{
        Write-Host "What just happened...This shouldn't be possible..."
    }
}