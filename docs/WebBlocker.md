# MAIN IDEA
* cli app that work like how git give command
* git (name of whole program) commit (one of function) -m "" (the flag)
* i don't know what kind of cli app it called


# WHAT IT DOES
[WebBlockerCli.psm1]

Command: wb init
* registering my cli app to background task
* (so it run every time use opened their device)

Command: wb start (-ON | -OFF) -Browser "chrome"
* nyala jika -on atau -on dipanggil sebelum -off
* buat storage default jika storage tidak ditemukan
* ambil semua data title dari STORAGE ke dalam array
* cek apakah browser dibuka (pake while true)
* tutup tab web yang punya title blacklist (pake foreach)

Command: wb info
* Status ON or Off
* Times on (milisceond -> formated "H hours - M minutes - S seconds"),
* First start running in formated date

[WebBlockerCli.psd1]
...


# STORAGE
what: script or function that create CSV file
where: $HOME\.webBlocker\WebBlocker.csv

how it look:

Title Ver:
title,message,created_at
Youtube,bla bla bla,2025-12-01
Tiktok,ble ble ble,2027-09-13
Youtube Music,blo blo blo,2026-08-07

URL Ver:
domain,ex,title,message,created_at
youtube,.com,Youtube,nuh uh,2026-12-12
tiktok,.com,Tiktok,hell nah,2026-12-13
instagram,.com,Instagram,not this time,2026-12-13

helper func:
* create new storage file if path is not exist