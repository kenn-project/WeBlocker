@{
    RootModule = 'WeBlocker.psm1'

    PowerShellVersion = '7.0'
    
    Description = 'Simple CLI App To Block Web Title Or Even Search Query.'
    
    Author = 'Moehammad Keanu Alfarel'

    ModuleVersion = '0.4.1'

    FunctionsToExport = @(
        'weblocker-init'
        'weblocker-add',
        'weblocker-del',
        'weblocker-update',
        'weblocker-get',
        "weblocker-start",
        "weblocker-restart",
        "weblocker-info"
    )

    AliasesToExport = @(
        "wbi",
        "wba",
        "wbd",
        "wbu",
        "wbg",
        "wbs",
        "wbr",
        "wbin"
    )

    GUID = '01a2a089-69cf-7c13-91af-ccfe9fa63ca1'

    CompatiblePSEditions = @('Core')
    
    PrivateData = @{
        PSData = @{
            Tags = @('CLI', 'PowerShell', 'Web', 'Blocker')
            ProjectUri = 'https://github.com/kenn-project/WeBlocker'
            LicenseUri = 'https://github.com/kenn-project/WeBlocker/blob/simple/LICENSE'
            ReleaseNotes = @'
v0.4.1 (2027-01-02)
- Added weblocker-init command so it start automaticly when you log on.
- Added start-program to replace old weblocker-start
- Changed weblocker-start to just call Start-ScheduledTask and Get-ScheduledTask
- Added weblocker-restart to Unregister, Reimport, Reinit, and Restart the WeBlocker
- Added weblocker-teardown to call Unregister-ScheduledTask and Import-Module
- Fix Some Miss Type When I Deploy This shi
- Delete that useless teardown
- Added weblocker-info to inform location, name and status of WeBlocker
'@
        }
    }

    CmdletsToExport = @()
    VariablesToExport = @()
}