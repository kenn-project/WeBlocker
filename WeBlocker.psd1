@{
    RootModule = 'WeBlocker.psm1'

    PowerShellVersion = '7.0'
    
    Description = 'Simple CLI App To Block Web Title Or Even Search Query.'
    
    Author = 'Moehammad Keanu Alfarel'

    ModuleVersion = '0.2.0'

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
            LicenseUri = 'https://github.com/kenn-project/WeBlocker/blob/simple/LICENSE'
            ReleaseNotes = @'
v0.2.0 (2026-12-28 - 2026-12-29)
- Added MIT LICENSE and linked LicenseUri on PowerShell Gallery
- Changed Some command flag format to all lower for one word flag.
- Update how `weblocker-start` Match Title So Case Like Block `Youtube` Doesn't Block `Youtube Music`
- Set `created_at` colum format from `yyyy-MM-dd` to `yyyy-MM-dd HH:mm:ss`
- Set new documentation for every command
'@
        }
    }

    CmdletsToExport = @()
    VariablesToExport = @()
}