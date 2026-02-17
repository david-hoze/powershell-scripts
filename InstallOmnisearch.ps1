# Set your vault path (change this!)
$vault = "C:\Users\natanh\repos\docs\torah-writing"
$pluginDir = "$vault\.obsidian\plugins\omnisearch"

# Backup originals
Copy-Item "$pluginDir\main.js" "$pluginDir\main.js.bak"

Write-Output "Before patch:"
dir "$pluginDir\main.js"
# Copy patched files
$patchedDir = "C:\Users\natanh\repos\obsidian-omnisearch\dist"
Copy-Item "$patchedDir\main.js" "$pluginDir\main.js"
Copy-Item "$patchedDir\manifest.json" "$pluginDir\manifest.json"
Copy-Item "$patchedDir\styles.css" "$pluginDir\styles.css"
Write-Output "After patch:"
dir "$pluginDir\main.js"