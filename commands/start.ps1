. (Join-Path $PSScriptRoot "init.ps1")
$taskname = "WeBlocker"


function start-program {
    param(
        [parameter(Mandatory)]
        [string[]]$browsers
    )
    
    if (-not $browsers -or $browsers.Count -eq 0) {
        Write-Error "No browsers configured. Run 'weblocker-start -browsers chrome,msedge' first."
        return
    }

    $moduleRoot = Split-Path -Path $PSScriptRoot -Parent
    . (Join-Path $moduleRoot '.\helper\storage.ps1')
    Create-Title-Storage
    
    $wscript = New-Object -ComObject WScript.Shell
    write-host "[$(get-date)] Program Had Started. Close This Tab Or 'CTRL + C' To Quit." -ForegroundColor Green

    while ($true) {
        $webtitles = @(Import-Csv -Path $script:StorageTitlePath | Select-Object -ExpandProperty title | Where-Object { -not [string]::IsNullOrWhiteSpace($_) })

        $activeTab = Get-Process -Name $browsers -ErrorAction SilentlyContinue |
            Select-Object -ExpandProperty MainWindowTitle |
            Where-Object { $_ -ne '' }
        $piecesOfTab = $activeTab -split " - "

        foreach ($webtitle in $WebTitles) {
            if ($webtitle -in $piecesOfTab) {
                $wscript.SendKeys('^w')
                Write-Host "[$(Get-Date)] User Opened Ilegal Query '$activeTab'" -ForegroundColor Red 
            }
        }
        Start-Sleep -Seconds 1
    }
}


function weblocker-start {
    Start-ScheduledTask -TaskName $taskname
    Get-ScheduledTask -TaskName $taskname
}
set-alias -Name wbs -value weblocker-start


function weblocker-teardown {
    write-host "`nBy Using This Command You Want WeBlocker To Not Active When You Log On" -ForegroundColor Cyan
    Unregister-ScheduledTask -TaskName $taskname
    # this one actually optional, i just add it so Unregister-ScheduledTask not alone
    Import-Module -Name $taskname -Force -DisableNameChecking
}
set-alias -Name wbt -value weblocker-teardown


function weblocker-restart {
    Unregister-ScheduledTask -TaskName $taskname -Confirm:$false
    Import-Module -Name $taskname -Force -DisableNameChecking
    
    Write-Host "`nInput Your Target Browser(s)" -ForegroundColor Cyan
    Write-Host "Tip: Leave It Blank Then Hit ENTER To Confirm" -ForegroundColor Yellow
    
    weblocker-init
    weblocker-start
}
set-alias -name wbr -value weblocker-restart