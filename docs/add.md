## MAIN COMMAND: weblocker-add [-Titles] <"Youtube","Tiktok">


## WHAT IT DOES
* validate and give default data if invalid.
* create new storage if path to storage is not found.
* open and add valid data to local csv file ($HOME\.weblocker\BlockedTitle.csv)
* write out in terminal new data that added to the .csv file


## COMMON QUESTION ASKED
### Q1: Do I have to type the exact full browser tab title, or just a keyword?
• Answer: Just a keyword (like "TikTok" or "YouTube"). WeBlocker uses wildcard matching (*keyword*), so any browser tab containing that word anywhere in its title will be blocked.

### Q2: What happens if I run weblocker-add on a brand-new computer before creating any CSV file?
• Answer: You don't need to create anything manually. If $HOME\.weblocker\BlockedTitle.csv does not exist yet, weblocker-add automatically creates the folder and CSV file before saving your new entry.

### Q3: Can I add multiple websites in a single command, or do I have to run it one by one?
• Answer: You can add multiple sites at once by separating them with commas (e.g., wba -Titles "TikTok", "Instagram", "YouTube"), and it will validate and print each newly added row to your terminal.