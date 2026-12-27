[string]$script:BaseDir = Join-Path $HOME ".weblocker"
[string]$script:StorageTitlePath = Join-Path $script:BaseDir "BlockedTitle.csv"
[string]$script:StorageURLPath = Join-Path $script:BaseDir "BlockedURL.csv"

# =====================================

function Ensure-StorageDir {
    if (-not (Test-Path -Path $script:BaseDir -PathType Container)) {
        New-Item -Path $script:BaseDir -ItemType Directory -Force | Out-Null
    }
}

function Create-Title-Storage {
    Ensure-StorageDir
    if (-not (Test-Path -Path $script:StorageTitlePath -PathType Leaf)) {
        "title,created_at" | Set-Content -Path $script:StorageTitlePath
    }
}

function Create-URL-Storage {
    Ensure-StorageDir
    if (-not (Test-Path -Path $script:StorageURLPath -PathType Leaf)) {
        "domain,ex,title,created_at" | Set-Content -Path $script:StorageURLPath
    }
}

# ======================================