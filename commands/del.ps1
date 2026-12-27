function weblocker-del {
    [CmdletBinding()]
    param(
        [ValidateScript({
                if ([string]::IsNullOrWhiteSpace($_)) {
                    throw 'Judul Website Tidak Boleh Kosong (examples: "" | " ").'
                }
                return $true
            })]
        [string]$Title,

        [ValidateScript({
                $ParsedDate = [DateTime]::MinValue
                if (-not [DateTime]::TryParseExact($_, "yyyy-MM-dd", [cultureinfo]::InvariantCulture, "None", [ref]$ParsedDate)) {
                    throw 'Format Tanggal Tidak Valid. Gunakan "YYYY-MM-DD" (example: 2026-12-21)'
                }
                return $true
            })]
        [string]$Date
    )

    $UseTitle = $PSBoundParameters.ContainsKey('Title')
    $UseDate = $PSBoundParameters.ContainsKey('Date')

    if (-not $UseTitle -and -not $UseDate) {
        Write-Host "`nYou must specify either -Title or -Date.`n" -ForegroundColor Red
        return
    }

    $moduleRoot = Split-Path -Path $PSScriptRoot -Parent
    . (Join-Path $moduleRoot 'Storage.ps1')
    Create-Title-Storage

    $AllRows = @(import-csv -Path $script:StorageTitlePath)
    [int]$BeforeDelete = $AllRows.Count

    $RemainingRows = @(
        if ($UseTitle -and $UseDate) {
            $AllRows | Where-Object { $_.title -ne $Title -and $_.created_at -ne $Date }
    
        }
        elseif ($UseTitle) {
            $AllRows | Where-Object { $_.title -ne $Title }
    
        }
        elseif ($UseDate) {
            $AllRows | Where-Object { $_.created_at -ne $Date }
        }
    )

    if ($RemainingRows.Count -gt 0) {
        $RemainingRows | Export-Csv -Path $script:StorageTitlePath
    }
    else {
        "title,created_at" | Set-Content -Path $script:StorageTitlePath
    }

    [int]$AfterDelete = $RemainingRows.Count
    [int]$FinalCount = $BeforeDelete - $AfterDelete

    Write-Host "`nBefore Deleting: $BeforeDelete Rows"
    Write-Host "After Deleting: $AfterDelete Rows"
    Write-Host "Deleted Count: $FinalCount Rows`n"
}
Set-Alias -Name wbd -Value weblocker-del
