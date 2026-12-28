function weblocker-update {
    param(
        [Parameter(Mandatory)]
        [string[]]$TargetTitles,

        [Parameter(Mandatory)]
        [string[]]$NewTitles
    )

    $TargetTitlesCount = $TargetTitles.Count
    if ($TargetTitlesCount -ne $NewTitles.Count) {
        throw "TargetTitles Item And NewTitles Item Do Not Have The Same Count"
    }
    Write-Verbose "Checked TargetTitles And NewTitles Length"


    $moduleRoot = Split-Path -Path $PSScriptRoot -Parent
    . (Join-Path $moduleRoot 'Storage.ps1')
    Create-Title-Storage
    Write-Verbose "Connected To Storage File ($script:StorageTitlePath)"


    $StorageData = @(Import-Csv -Path $script:StorageTitlePath).title
    $CurrentDate = Get-Date -Format "yyyy-MM-dd"
    $UpdatedCount = 0
    Write-Verbose "Imported All Rows From $script:StorageTitlePath`n"


    foreach ($Row in $StorageData) {
        for ($index = 0 ; $index -lt $TargetTitlesCount ; $index++) {
            if ($Row.title -eq $TargetTitles[$index]) {

                if ($NewTitles[$index] -in $StorageData) {
                    Write-Host "'$($NewTitles[$index])' Is Already In '$script:StorageTitlePath'" -ForegroundColor Yellow
                    continue
                }
                $Row.title = $NewTitles[$index]
                $Row.created_at = $CurrentDate
                $UpdatedCount++
                Write-host "Updated '$($TargetTitles[$index])' To '$($NewTitles[$index])'" -ForegroundColor Cyan

            }
        }
    }

    if ($UpdatedCount -gt 0) {
        $StorageData | Export-Csv -Path $script:StorageTitlePath
        write-host "`nSuccesfully Updated $UpdatedCount Rows Out Of $TargetTitlesCount Rows" -ForegroundColor Green
    
    } else {
        Write-Host "`nNo Rows Updated Out Of $TargetTitlesCount Rows" -ForegroundColor DarkYellow
    }
}
Set-Alias -Name wbu -Value weblocker-update