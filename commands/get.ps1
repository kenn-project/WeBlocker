function weblocker-get {
    param(
        [switch]$All,
        [string]$Title,
        [string]$Date
    )

    if (
        -not $PSBoundParameters.ContainsKey('All') -and 
        -not $PSBoundParameters.ContainsKey('Title') -and
        -not $PSBoundParameters.ContainsKey('Date')
    ) {
        Write-Host "`nYou must specify -All, -Title, or -Date.`n" -ForegroundColor Red
        return
    }

    $moduleRoot = Split-Path -Path $PSScriptRoot -Parent
    . (Join-Path $moduleRoot 'Storage.ps1')
    Create-Title-Storage

    $FirstFlag = $PSBoundParameters.Keys | Select-Object -First 1
    $Results = switch ($FirstFlag) {
        "All" { Import-Csv -Path $script:StorageTitlePath }
        "Title" { Import-Csv -Path $script:StorageTitlePath | Where-Object { $_.title -eq $Title } }
        "Date" { Import-Csv -Path $script:StorageTitlePath | Where-Object { $_.created_at -eq $Date } }
    }

    if ($Results) {
        $Results | Format-Table -AutoSize -Wrap
    }
    else {
        Write-Host "`nNo matching records found.`n" -ForegroundColor Yellow
    }
}
Set-Alias -Name wbg -Value weblocker-get
