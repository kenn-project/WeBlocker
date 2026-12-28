function weblocker-add {
    param(
        [Parameter(Mandatory)]
        [string[]]$Titles
    )

    $moduleRoot = Split-Path -Path $PSScriptRoot -Parent
    . (Join-Path $moduleRoot 'Storage.ps1')
    Create-Title-Storage

    foreach ($Title in $Titles) {
        $DuplicateItems = (Import-Csv -Path $script:StorageTitlePath).title | Where-Object { $_ -eq $Title }
    
        if ($DuplicateItems.Count -gt 0) {
            Write-Host "`nYou Already Add '$Title' Web Title To The Storage." -ForegroundColor Red
            Write-Host "Check It For Your Self >>> $script:StorageTitlePath`n" -ForegroundColor Yellow
            continue
        }

        $CurrentDate = Get-Date -Format "yyyy-MM-dd"

        $NewData = [PSCustomObject]@{
            title      = $Title
            created_at = $CurrentDate
        }

        $NewData | Export-Csv -Path $script:StorageTitlePath -Append

        Write-Host "`nNew Row Added Successfully" -ForegroundColor Green
        write-host "Title: $Title" -ForegroundColor Green
        write-host "Created At: $CurrentDate" -ForegroundColor Green
        Write-Host "Check It For Your Self >>> $script:StorageTitlePath`n" -ForegroundColor Yellow
    }
}

Set-Alias -Name wba -Value weblocker-add
