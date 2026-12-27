function weblocker-start {
    param(
        [parameter(Mandatory)]
        [string[]]$Browsers
    )

    $moduleRoot = Split-Path -Path $PSScriptRoot -Parent
    . (Join-Path $moduleRoot 'Storage.ps1')
    Create-Title-Storage
    
    if (-not $Browsers -or $Browsers.Count -eq 0) {
        Write-Error "No browsers configured. Run 'WeBlocker init -Browsers chrome,msedge' first."
        return
    }

    $wscript = New-Object -ComObject WScript.Shell
    $WaktuKejadian = Get-Date -Format 'yyyy-MM-dd HH:mm:ss'
    Write-Host "[$WaktuKejadian] Program Started. Please Don't Close This Tab..." -ForegroundColor Green

    while ($true) {
        $WebTitles = @(Import-Csv -Path $script:StorageTitlePath | Select-Object -ExpandProperty title | Where-Object { -not [string]::IsNullOrWhiteSpace($_) })
        Start-Sleep -Seconds 3

        $activeTabs = Get-Process -Name $Browsers -ErrorAction SilentlyContinue |
        Where-Object { $_.MainWindowTitle -ne '' }

        foreach ($Tabs in $activeTabs) {
            foreach ($Target in $WebTitles) {
                if ($Tabs.MainWindowTitle -like "*$Target*") {
                    # $wsript.AppActivate($Tabs.Id) # what it does? it said "You cannot call a method on a null-valued expression."
                    $wscript.SendKeys('^w')
                    $WaktuKejadian = Get-Date -Format 'yyyy-MM-dd HH:mm:ss'
                    
                    Write-Host "[$WaktuKejadian] USER OPENED ILLEGAL WEB..." -ForegroundColor Red
                    Start-Sleep -Seconds 3
                }
            }
        }
    }
}
set-alias -Name wbs -value weblocker-start