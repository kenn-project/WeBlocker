function weblocker-get {
    [CmdletBinding(DefaultParameterSetName = "all")]
    param(
        [parameter(ParameterSetName="all")]
        [switch]$all,

        [parameter(ParameterSetName="filter")]
        [string[]]$titles,
        [parameter(ParameterSetName="filter")]
        [string[]]$dates
    )

    if (-not $all -and -not $titles -and -not $dates) {
        Write-Host "WARNING: You must specify -all, -titles, or -dates." -ForegroundColor DarkYellow
        return
    }

    $moduleRoot = Split-Path -Path $PSScriptRoot -Parent
    . (Join-Path $moduleRoot '.\helper\storage.ps1')
    Create-Title-Storage
    Write-Verbose "Connected To Storage Helper File At '$(Join-Path $moduleRoot '.\helper\storage.ps1')'"

    $Results = Import-Csv -Path $script:StorageTitlePath
    Write-Verbose "Imported All Rows From '$script:StorageTitlePath'"

    if (-not $all) {
        $datePattern = if ($dates) { ($dates | ForEach-Object { [regex]::Escape($_) }) -join "|" }
        $titlePattern = if ($titles) { ($titles | ForEach-Object { [regex]::Escape($_) }) -join "|" }
        Write-Verbose "Turn Titles Or Dates Array Into Regex String For -nomatch Searching"
        
        $Results = $Results | Where-Object {
            ($titles -and $_.title -match $titlePattern) -or
            ($dates -and $_.created_at -match $datePattern)
        }
        Write-Verbose "Filtered All Imported Row Acording To Titles Or Dates Regex"
    }
    
    if ($Results) { $Results | Format-Table -AutoSize -Wrap }
    else { Write-Host "WARNING: No Matching Records Found In '$script:StorageTitlePath'" -ForegroundColor DarkYellow }
}
Set-Alias -Name wbg -Value weblocker-get