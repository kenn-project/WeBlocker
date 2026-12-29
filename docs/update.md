## COMMAND: weblocker-update -TargetTitles Youtube,Pinterest -NewTitles Tiktok,Instagram

## WHAT IT DOES
* pick only the first switch flag (start left)
* open and filter WebBlocker.csv by -domain data
* update new value acording to switch flag with -new data if -domain is found
* send warning if -domain not found.

## COMMON ASKED QUESTION
### Q1: When should I use weblocker-update instead of deleting and re-adding an entry?
• Answer: Use weblocker-update -TargetTitle "Youtube" -NewTitle "Tiktok" when you want to fix a typo or narrow down a keyword in place without losing the row's original creation date.

### Q2: What happens if -TargetTitle doesn't match anything in my CSV file?
• Answer: Nothing gets overwritten—WeBlocker prints a warning letting you know the target entry wasn't found so you can check your spelling with wbg -All.

### Q3: Does weblocker-update change the browser tab directly or just my saved CSV list?
• Answer: It updates your saved CSV storage file. If weblocker-start is currently running, it will immediately start matching against your updated title on its next loop check.