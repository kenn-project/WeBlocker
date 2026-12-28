@{
    RootModule = 'WeBlocker.psm1'

    PowerShellVersion = '7.0'
    
    Description = 'Simple CLI App To Block Web Title Or Even Search Query.'
    
    Author = 'Moehammad Keanu Alfarel'

    ModuleVersion = '0.1.1'

    FunctionsToExport = @(
        'weblocker-add',
        'weblocker-del',
        'weblocker-update',
        'weblocker-get',
        "weblocker-start"
    )

    AliasesToExport = @(
        "wba",
        "wbd",
        "wbu",
        "wbg",
        "wbs"
    )

    GUID = '01a2a089-69cf-7c13-91af-ccfe9fa63ca1'

    CompatiblePSEditions = @('Core')
    
    PrivateData = @{
        PSData = @{
            Tags = @('CLI', 'PowerShell', 'Web', 'Blocker')
            ProjectUri = 'https://github.com/kenn-project/WeBlocker'
            ReleaseNotes = @'
v0.1.1 (2026-12-28)
- Added README documentation, instalation step, and command FAQs
- Linked to public github repository
- Added multirows update and delete
- Deleted weblocker-restart command
'@  
        }
    }

    CmdletsToExport = @()
    VariablesToExport = @()
}