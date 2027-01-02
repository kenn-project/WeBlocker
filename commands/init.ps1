function weblocker-init {
    param(
        [Parameter(Mandatory, Position = 0)]
        [string[]]$browsers
    )

    if (-not $browsers -or $browsers.Count -eq 0) {
        Write-Error "No browsers configured. Run 'weblocker-init -browsers chrome,msedge' first."
        return
    }

    $browserList = $browsers -join ","

    $startScript = (Join-Path $PSScriptRoot "start.ps1")
    $commandToRun = ". '$startScript' ; start-program -browsers $browserList"
    $pwshPath = (Get-Process -Id $PID).Path

    $action = New-ScheduledTaskAction -Execute $pwshPath -Argument "-NoProfile -WindowStyle Hidden -ExecutionPolicy Bypass -Command $commandToRun"
    $trigger = New-ScheduledTaskTrigger -AtLogOn -User $env:USERNAME
    $settings = New-ScheduledTaskSettingsSet -AllowStartIfOnBatteries -DontStopIfGoingOnBatteries -ExecutionTimeLimit (New-TimeSpan -Days 0)

    . $startScript
    Register-ScheduledTask -TaskName $taskname -Action $action -Trigger $trigger -Settings $settings -Force
}
Set-Alias -Name wbi -Value weblocker-init