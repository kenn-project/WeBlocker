function weblocker-del {
    [CmdletBinding()]
    param(
        [string[]]$Titles,
        [string[]]$Dates
    )

    $UseTitle = $PSBoundParameters.ContainsKey('Titles')
    $UseDate = $PSBoundParameters.ContainsKey('Dates')

    if (-not $UseTitle -and -not $UseDate) {
        Write-Host "`nYou must specify either -Title or -Date.`n" -ForegroundColor Red
        return
    }

    $moduleRoot = Split-Path -Path $PSScriptRoot -Parent
    . (Join-Path $moduleRoot 'Storage.ps1')
    Create-Title-Storage

    $AllRows = @(import-csv -Path $script:StorageTitlePath)
    $BeforeDelete = $AllRows.Count

    $RemainingRows = @(
        if ($UseTitle) { $AllRows | Where-Object { $_.title -notin $Titles} }
        if ($UseDate) { $AllRows | Where-Object { $_.created_at -notin $Dates } }
    )

    Write-Debug "$($RemainingRows.Count)"

    if ($RemainingRows.Count -gt 0) { $RemainingRows | Export-Csv -Path $script:StorageTitlePath }
    else { "title,created_at" | Set-Content -Path $script:StorageTitlePath }

    $AfterDelete = $RemainingRows.Count
    $FinalCount = $BeforeDelete - $AfterDelete

    Write-Host "`nBefore Deleting: $BeforeDelete Rows"
    Write-Host "After Deleting: $AfterDelete Rows"
    Write-Host "Deleted Count: $FinalCount Rows`n"
}
Set-Alias -Name wbd -Value weblocker-del