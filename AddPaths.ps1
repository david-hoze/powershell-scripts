# Define the list of new paths to add
$newPaths = @(
    "C:\Users\natanh\tools\PortableGit\bin",
    "C:\Users\natanh\tools\PortableGit\cmd",
    "C:\Users\natanh\PortableHaskell\cabal\bin",
    "C:\Users\natanh\PortableHaskell\ghcup\bin",
    "C:\Users\natanh\tools\Rclone",
    "C:\Users\natanh\tools\node",
    "C:\Users\natanh\FirefoxPortable",
    "C:\Users\natanh\tools\cursor",
    "C:\Users\natanh\ObsidianPortable",
    "C:\Users\natanh\repos\powershell-scripts",
    "C:\Program Files\WinRAR"
)

# Get the current User PATH from the registry to ensure we don't duplicate
$oldPath = [Environment]::GetEnvironmentVariable("Path", "User")
$pathList = $oldPath -split ";"

foreach ($path in $newPaths) {
    if ($pathList -notcontains $path) {
        $pathList += $path
        Write-Host "Adding: $path" -ForegroundColor Cyan
    } else {
        Write-Host "Already exists: $path" -ForegroundColor Yellow
    }
}

# Join them back together and update the Environment Variable
$updatedPath = $pathList -join ";"
[Environment]::SetEnvironmentVariable("Path", $updatedPath, "User")

Write-Host "`nPath update complete! Please restart your terminal to see changes." -ForegroundColor Green
