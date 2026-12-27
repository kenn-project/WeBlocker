## COMMAND: wb update-title -TargetTitle "Youtube" -NewTitle "Tiktok" 





## COMMAND: wb update -TargetTitle "Youtube" [-NewTitle "Tiktok" | -NewMessage ""]

## WHAT IT DOES
* pick only the first switch flag (start left)
* open and filter WebBlocker.csv by -domain data
* update new value acording to switch flag with -new data if -domain is found
* send warning if -domain not found.