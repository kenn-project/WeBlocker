# Changelog

All notable changes to **WeBlocker** will be documented in this file.

## - 2027-01-01
### Added
- Added weblocker-init command so it start automaticly when you log on.
- - Added start-program to replace old weblocker-start.
- Added weblocker-restart to Unregister, Reimport, Reinit, and Restart the WeBlocker.
- Added weblocker-teardown to call Unregister-ScheduledTask and Import-Module.
- Added weblocker-info to inform location, name and status of WeBlocker.

### Changed
- Changed weblocker-start to just call Start-ScheduledTask and Get-ScheduledTask.
- Delete that useless teardown and replace it with info command.
- Fixed some version typo shi

---

## - 2026-12-29
### Changed
- Some command flag format to all lower for one word flag.
- Update how `weblocker-start` Match Title So Case Like Block `Youtube` Doesn't Block `Youtube Music`.
- Set `created_at` colum format from `yyyy-MM-dd` to `yyyy-MM-dd HH:mm:ss`.
- Set new documentation for every command.

---

## - 2026-12-28
### Added
- Added complete `README.md` with terminal (`Install-Module`) and manual/GUI installation guides.
- Added command usage examples and FAQs for `add`, `del`, `get`, `update`, `start`, and `refresh`.
- Added `ProjectUri` linking directly to the public GitHub repository.
- Added multirows update and delete.
- Added MIT LICENSE and linked LicenseUri on Github and PowerShell Gallery.

### Changed
- Set `CompatiblePSEditions` to `@('Core')` to match `PowerShellVersion = '7.0'`.
- Stored blocklist CSV data in `$HOME\.weblocker` so user blocklists stay safe across module updates.
- Deleted `weblocker-restart` and `wbr` command.

---

## - 2026-12-27
### Added
- Initial release of **WeBlocker** on PowerShell Gallery.
- Core CLI commands and aliases: `weblocker-add` (`wba`), `weblocker-get` (`wbg`), `weblocker-update` (`wbu`), `weblocker-del` (`wbd`), `weblocker-start` (`wbs`), and `weblocker-refresh` (`wbr`).