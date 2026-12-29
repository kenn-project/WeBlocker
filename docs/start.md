## MAIN COMMAND: weblocker-start [-browsers] <chrome,msedge>


## WHAT IT DOES (translate this to english)
• Create default storage if the storage file is not found.
• Load all blocked title entries from storage into an array.
• Continuously check if the target browsers are open (using a while ($true) loop).
• Close any browser tab whose title matches the blacklist (using a foreach loop).


## COMMON QUESTION ASKED
### Q1: Which browser names should I pass to -Browsers?
• Answer: Use the browser's Windows process name without .exe—such as chrome, msedge, brave, or firefox. You can monitor multiple browsers at once by separating them with commas (wbs -Browsers chrome,msedge).

### Q2: Do I have to restart weblocker-start every time I add a new site to my blocklist?
• Answer: No. Because the loop re-reads your CSV storage file on every cycle, any site you add or remove using wba or wbd takes effect automatically within a few seconds.

### Q3: Why does my terminal stay busy after running weblocker-start, and how do I stop it?
• Answer: weblocker-start runs an intentional continuous loop (while ($true)) to actively guard your browsers. Keep that terminal tab open while focusing, and press Ctrl + C whenever you want to stop the watcher.