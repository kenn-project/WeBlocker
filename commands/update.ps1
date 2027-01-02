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
    . (Join-Path $moduleRoot 'storage.ps1')
    Create-Title-Storage
    Write-Verbose "Connected To Storage Helper File '$(Join-Path $moduleRoot '.\helper\storage.ps1')'"

    $StorageData = @(Import-Csv -Path $script:StorageTitlePath).title
    $CurrentDate = Get-Date -Format "yyyy-MM-dd"
    $UpdatedCount = 0
    Write-Verbose "Imported All Rows From $script:StorageTitlePath`n"
    
    foreach ($Row in $StorageData) {
        for ($index = 0 ; $index -lt $TargetTitlesCount ; $index++) {
            if ($Row.title -eq $TargetTitles[$index]) {
                if ($NewTitles[$index] -in $StorageData) {
                    Write-Host "WARNING: '$($NewTitles[$index])' Is Already In '$script:StorageTitlePath'" -ForegroundColor DarkYellow
                    continue
                }
                Write-Verbose "Validated New Title From Duplicate"

                $Row.title = $NewTitles[$index]
                $Row.created_at = $CurrentDate
                $UpdatedCount++
                Write-host "SUCCESS: Updated '$($TargetTitles[$index])' To '$($NewTitles[$index])'" -ForegroundColor Cyan
            }
        }
        Write-Verbose "Looped All Through TargetTitles And NewTitles"
    }
    Write-Verbose "Looped All Rows Inside StorageData"


    if ($UpdatedCount -gt 0) {
        $StorageData | Export-Csv -Path $script:StorageTitlePath
        write-host "SUCCESS: Updated Total $UpdatedCount Rows Out Of $TargetTitlesCount Rows" -ForegroundColor Green
    
    } else {
        Write-Host "WARNING: No Rows Updated Out Of $TargetTitlesCount Rows" -ForegroundColor DarkYellow
    }
}
Set-Alias -Name wbu -Value weblocker-update