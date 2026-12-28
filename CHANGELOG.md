# Changelog

All notable changes to **WeBlocker** will be documented in this file.

## - 2026-12-28
### Added
- Added complete `README.md` with terminal (`Install-Module`) and manual/GUI installation guides.
- Added command usage examples and FAQs for `add`, `del`, `get`, `update`, `start`, and `refresh`.
- Added `ProjectUri` linking directly to the public GitHub repository.
- Added multirows update and delete

### Changed
- Set `CompatiblePSEditions` to `@('Core')` to match `PowerShellVersion = '7.0'`.
- Stored blocklist CSV data in `$HOME\.weblocker` so user blocklists stay safe across module updates.
- Deleted `weblocker-restart` and `wbr` command

---

## - 2026-12-27
### Added
- Initial release of **WeBlocker** on PowerShell Gallery.
- Core CLI commands and aliases: `weblocker-add` (`wba`), `weblocker-get` (`wbg`), `weblocker-update` (`wbu`), `weblocker-del` (`wbd`), `weblocker-start` (`wbs`), and `weblocker-refresh` (`wbr`).