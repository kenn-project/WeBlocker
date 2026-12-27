function weblocker-update {
    param(
        [Parameter(Mandatory)]
        [string]$TargetTitle,

        [Parameter(Mandatory)]
        [string]$NewTitle
    )

    $moduleRoot = Split-Path -Path $PSScriptRoot -Parent
    . (Join-Path $moduleRoot 'Storage.ps1')
    Create-Title-Storage

    $StorageData = @(Import-Csv -Path $script:StorageTitlePath)
    $CurrentDate = Get-Date -Format "yyyy-MM-dd"
    $UpdatedCount = 0

    foreach ($Row in $StorageData) {
        if ($Row.title -eq $TargetTitle) { 
            $Row.title = $NewTitle
            $Row.created_at = $CurrentDate
            $UpdatedCount++
        }
    }

    if ($UpdatedCount -gt 0) {
        $StorageData | Export-Csv -Path $script:StorageTitlePath
        write-host "`nUpdated New Title From '$TargetTitle' Into '$NewTitle'`n" -ForegroundColor Green

    }
    else {
        Write-Host "`nNo rows found matching '$TargetTitle'.`n" -ForegroundColor Yellow
    }
}
Set-Alias -Name wbu -Value weblocker-update