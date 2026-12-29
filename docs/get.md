## COMMAND: weblocker-get [-all] | [-titles] <Youtube,Tiktok> | [-dates] <yyyy-MM-dd HH:ss, yyyy-MM-dd>


## WHAT IT DOES?
* Import CSV file from $HOME\.weblocker\BlockedTitle.csv
* Filter every row if using -Title or -Date
* Return in built in Table Format PowerShell


## COMMON QUESTION ASKED
### Q1: How do I see every website currently on my blocklist?
• Answer: Run weblocker-get -All (or wbg -All). It reads your CSV file from $HOME\.weblocker\BlockedTitle.csv and displays all saved entries in a clean PowerShell table.

### Q2: Can I search my blocklist without scrolling through the whole table?
• Answer: Yes. Pass -Title "YouTube" to find a specific blocked site, or pass -Date "YYYY-MM-DD" to see only the websites you added on that specific date.

### Q3: Does weblocker-get change or modify my blocklist file?
• Answer: No—it is strictly read-only. It only imports and filters the rows to display them in your terminal without touching the CSV file.