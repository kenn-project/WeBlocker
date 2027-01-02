function weblocker-add {
    param(
        [Parameter(Mandatory)]
        [string[]]$titles
    )

    $moduleRoot = Split-Path -Path $PSScriptRoot -Parent
    . (Join-Path $moduleRoot '.\helper\storage.ps1')
    Create-Title-Storage
    Write-Verbose "Connected To Storage Helper File At '$(Join-Path $moduleRoot '.\helper\storage.ps1')'"

    foreach ($Title in $titles) {
        $DuplicateItems = (Import-Csv -Path $script:StorageTitlePath).title | Where-Object { $_ -eq $Title }
        Write-Verbose "Imported All Duplicate Items From '$script:StorageTitlePath'"

        if ($DuplicateItems.Count -gt 0) {
            Write-Host "`nWARNING: You Already Add '$Title' Title To The '$script:StorageTitlePath'." -ForegroundColor DarkYellow
            continue
        }
        Write-Verbose "Validated New Title From Duplicate"
        
        $CurrentDate = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
        $NewData = [PSCustomObject]@{
            title      = $Title
            created_at = $CurrentDate
        }
        $NewData | Export-Csv -Path $script:StorageTitlePath -Append
        Write-Host "SUCCESS: New Row Added To The '$script:StorageTitlePath'" -ForegroundColor Green
    }
}

Set-Alias -Name wba -Value weblocker-add
