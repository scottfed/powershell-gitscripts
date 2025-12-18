cls
# Navigate to your local repo
$repoPath = "D:\temp\Gittest\DatabaseProjects"
Set-Location $repoPath

# Fetch latest remote info
Write-Host "Fetching latest remote info..."
git fetch origin

Write-Host "`nBranches with changes compared to remote:"
git for-each-ref --format="%(refname:short) %(upstream:short) %(push:track)" refs/heads/ | ForEach-Object {
    $line = $_
    if ($line -match "\[ahead|behind") {
        if ($line -match "ahead" -and $line -match "behind") {
            Write-Host $line -ForegroundColor Yellow
        } elseif ($line -match "ahead") {
            Write-Host $line -ForegroundColor Green
        } elseif ($line -match "behind") {
            Write-Host $line -ForegroundColor Red
        }
    }
}
