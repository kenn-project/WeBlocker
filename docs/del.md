## COMMAND: weblocker-del [-titles] <Youtube,Pinterset> | [-dates] <yyyy-MM-dd HH:ss, yyyy-MM-dd>


## WHAT IT DOES
* return warning if one of flag is invalid or both is empty
* open path and delete storage row by -Title or -Date (could be both)
* give 0 if data not found then return overall count of succesfull deleeted


## COMMON QUESTION ASKED
### Q1: How do I unblock a specific website without wiping out my entire blocklist?
• Answer: Pass the -Title flag with the exact entry you want to remove (e.g., wbd -Title "YouTube"). It removes only the matching row and prints how many rows were deleted.

### Q2: When would I use -Date instead of -Title?
• Answer: Use -Date "YYYY-MM-DD" (for example, wbd -Date "2026-12-27") when you want to bulk-remove every website you added on a specific day—such as cleaning up temporary blocks you added during a study session.

### Q3: What happens if I type a title or date that isn't in my blocklist (or use the wrong date format)?
• Answer: If the entry doesn't exist, nothing breaks—it simply returns 0 deleted items. If the date isn't formatted as YYYY-MM-DD or you leave both -Title and -Date empty, it stops and warns you before touching your CSV file.