function weblocker-start {
    param(
        [parameter(Mandatory)]
        [string[]]$browsers
    )
    
    if (-not $browsers -or $browsers.Count -eq 0) {
        Write-Error "No browsers configured. Run 'WeBlocker init -Browsers chrome,msedge' first."
        return
    }

    $moduleRoot = Split-Path -Path $PSScriptRoot -Parent
    . (Join-Path $moduleRoot 'Storage.ps1')
    Create-Title-Storage
    Write-Verbose "Connected To Storage Helper File At '$(Join-Path $moduleRoot 'Storage.ps1')'"

    $wscript = New-Object -ComObject WScript.Shell
    $WaktuKejadian = Get-Date -Format 'yyyy-MM-dd HH:mm:ss'
    Write-Host "[$WaktuKejadian] Program Started Please Don't Close This Tab" -ForegroundColor Green

    while ($true) {
        $WebTitles = @(Import-Csv -Path $script:StorageTitlePath | Select-Object -ExpandProperty title | Where-Object { -not [string]::IsNullOrWhiteSpace($_) })
        write-verbose "Imported All Non Empty Titles From '$script:StorageTitlePath'"

        $activeTabs = Get-Process -Name $browsers -ErrorAction SilentlyContinue |
                        Select-Object -ExpandProperty MainWindowTitle |
                        Where-Object { $_ -ne '' }
        write-verbose "Get All Non Empty Tabs From Selected Browser ($($browsers -join " | "))"

        foreach ($activeTab in $activeTabs) {
            $piecesOfTab = $activeTabs -split " - "

            foreach ($webtitle in $WebTitles) {
                if ($webtitle -in $piecesOfTab) {
                    $wscript.SendKeys('^w')
                    $WaktuKejadian = Get-Date -Format 'yyyy-MM-dd HH:mm:ss'
                    Write-Host "[$WaktuKejadian] USER OPENED ILLEGAL QUERY '$activeTabs'" -ForegroundColor Red
                    Start-Sleep -Seconds 1
                }
            }
        }
    }
}
set-alias -Name wbs -value weblocker-start