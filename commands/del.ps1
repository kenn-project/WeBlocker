function weblocker-del {
    [CmdletBinding()]
    param(
        [string[]]$titles,
        [string[]]$dates
    )

    $UseTitle = $PSBoundParameters.ContainsKey('titles')
    $UseDate = $PSBoundParameters.ContainsKey('dates')

    if (-not $UseTitle -and -not $UseDate) {
        Write-Host "`nYou must specify either -Title or -Date.`n" -ForegroundColor Red
        return
    }

    $moduleRoot = Split-Path -Path $PSScriptRoot -Parent
    . (Join-Path $moduleRoot '.\helper\storage.ps1')
    Create-Title-Storage
    Write-Verbose "Connected To Storage Helper File '$(Join-Path $moduleRoot '.\helper\storage.ps1')'"

    $AllRows = @(import-csv -Path $script:StorageTitlePath)
    $BeforeDelete = $AllRows.Count
    Write-Verbose "Imported All Rows From '$script:StorageTitlePath'"

    $titlePattern = if($titles) { 
        ($titles | ForEach-Object { [regex]::Escape($_) }) -join "|"
        Write-Verbose "Turn titles Array Into Regex String '$titlePattern' For -match Searching"
    }
    $datePattern = if ($dates) { 
        ($dates | ForEach-Object { [regex]::Escape($_) }) -join "|" 
        Write-Verbose "Turn dates Array Into Regex String '$datePattern' For -match Searching"
    }

    $RemainingRows = $AllRows | Where-Object {
        ($titles -and $_.title -notmatch $titlePattern) -or 
        ($dates -and $_.created_at -notmatch $datePattern)       
    }
    Write-Verbose "Filtered All Rows And Only Took That Does Not Match The Pattern"

    $AfterDelete = $RemainingRows.Count
    if ($AfterDelete -gt 0) { $RemainingRows | Export-Csv -Path $script:StorageTitlePath }
    else { "title,created_at" | Set-Content -Path $script:StorageTitlePath }

    $FinalCount = $BeforeDelete - $AfterDelete
    Write-Host "SUCCES: Deleted Total $FinalCount Rows Out Of $BeforeDelete Rows" -ForegroundColor Green
}
Set-Alias -Name wbd -Value weblocker-del