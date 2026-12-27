@{
    RootModule = 'WeBlocker.psm1'

    PowerShellVersion = '7.0'
    
    Description = 'Just Use Other Software Bro...'
    
    Author = 'Kenn'

    ModuleVersion = '0.1.0'

    FunctionsToExport = @(
        'weblocker-refresh',
        'weblocker-add',
        'weblocker-del',
        'weblocker-update',
        'weblocker-get',
        "weblocker-start"
    )

    AliasesToExport = @(
        "wbr",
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
            Tags = @('CLI', 'WeBlocker', 'PowerShell')
            ProjectUri = 'https://github.com/kenn-project/WeBlocker'
        }
    }

    CmdletsToExport = @()
    VariablesToExport = @()
}
