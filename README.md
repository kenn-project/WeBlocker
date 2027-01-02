# WeBlocker

A lightweight PowerShell 7+ CLI tool that monitors your active browser tabs and automatically closes distracting websites or even queries on your blocklist.

---

## Requirements

- **PowerShell 7.0 or higher (`pwsh`)** — [Download PowerShell 7](https://learn.microsoft.com/en-us/powershell/scripting/install/install-powershell-on-windows?view=powershell-7.6)
- **Windows OS** (uses `WScript.Shell` to send `Ctrl + W` to active browser windows)

---

## Installation

### Option 1: Terminal (Recommended — via PowerShell Gallery)

1. Open **PowerShell 7 (`pwsh`)**.
2. Run the install command:
   ```powershell
   Install-Module -Name WeBlocker -Scope CurrentUser
   ```
3. If prompted to trust the repository (`PSGallery`), type **`Y`** and press **Enter**.
4. Verify the installation:
   ```powershell
   Get-Command -Module WeBlocker
   ```

---

### Option 2: Manual / GUI Installation (via GitHub ZIP)

1. Go to the [WeBlocker GitHub Repository](https://github.com/kenn-project/WeBlocker).
2. Click the green **`<> Code`** button -> **`Download ZIP`**.
3. Right-click the downloaded `.zip` file -> **`Extract All...`**.
4. Rename the extracted folder to **`WeBlocker`** (make sure `WeBlocker.psd1` and `WeBlocker.psm1` are directly inside it, not nested in an extra subfolder).
5. Open **File Explorer** and navigate to your PowerShell Modules folder:
   ```text
   C:\Users\<YourUsername>\Documents\PowerShell\Modules\
   ```
   *(If you use OneDrive backup for Documents, place it in `C:\Users\<YourUsername>\OneDrive\Documents\PowerShell\Modules\` instead.)*
6. Move the **`WeBlocker`** folder into that `Modules` directory.
7. Open a new **PowerShell 7 (`pwsh`)** window — your commands are now ready to use globally.

---

## Commands & When to Use Them

| Command | Alias | Purpose | When to Use |
| :-| :-| :-| :-|
| `weblocker-add` | `wba` | Adds one or more website keywords to your blocklist. | Whenever you want to block new distracting sites (e.g., `"TikTok"`, `"YouTube"`). |
| `weblocker-get` | `wbg` | Lists blocked websites (all entries, or filtered by title/date). | When you want to inspect your saved blocklist. |
| `weblocker-update` | `wbu` | Renames an existing blocked title keyword. | When you made a typo or want to refine a keyword. |
| `weblocker-del` | `wbd` | Deletes blocked entries by title or creation date. | When you want to unblock a site or clean up old entries. |
| `weblocker-start` | `wbs` | Starts the watcher loop to close matching browser tabs. | When you want WeBlocker actively guarding your browser. |
| `weblocker-restart` | `wbr` | Restart WeBlocker Without Have To Run init, Start, Unregister, Or Reimport | When you want to sync the latest changes or when you lazy |
| `weblocker-info` | `wbin` | Let you know current info of WeBlocker | When You Want to know where it sit or status |

---

## How to Use (Examples)

### 1. Add sites to your blocklist (`weblocker-add` / `wba`)
Pass one or more keywords that appear in the browser tab's title:
```powershell
# Add a single site
weblocker-add -titles "TikTok", "Instagram"

# Add multiple sites at once using the alias
wba -titles "TikTok", "Instagram", "YouTube"
```

### 2. View your blocklist (`weblocker-get` / `wbg`)
```powershell
# Show all blocked sites
weblocker-get -all

# Filter by titles or dates (YYYY-MM-DD)
wbg -titles "TikTok", "Youtube"
wbg -dates "2026-12-27", "2026-12-29"
```

### 3. Update or delete a blocked site (`weblocker-update` / `weblocker-del`)
```powershell
# Update an existing entry
weblocker-update -TargetTitle "TikTok" -NewTitle "TikTok - Make Your Day"

# Delete by title or by date (YYYY-MM-DD)
weblocker-del -titles "Instagram", "Tiktok"
wbd -dates "2026-12-27"
```

### 4. Init and Start blocking distracting tabs (`weblocker-init` / `wbi` | `weblocker-start` / `wbs`)
Pass the browser process names you use (`chrome`, `msedge`, `brave`, `firefox`) then start it:
```powershell
# Register WeBlocker So It Activate When You Log On
weblocker-init -browsers chrome,msedge
wbi -browsers chrome,brave

# Start It Right Now If You Don't Want To Log Out
weblocker-start
wbs
```
Keep the terminal window open while you work. Whenever an active browser tab matches a title in your blocklist, WeBlocker automatically sends `Ctrl + W` to close it.

### 5. Restart The Program (`weblocker-restart` | `wbr`)
```powershell
# If You're To Lazy To Execute 4 Command Of Unregister, Import, Init And Start
weblocker-restart
wbr
```

### 6. Restart The Program (`weblocker-info` | `wbin`)
```powershell
weblocker-info
wbin
```