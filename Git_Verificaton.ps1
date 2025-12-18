cls
# Variables
$repoPath = "D:\temp\Gittest\DatabaseProjects"
Set-Location $repoPath
$branch = "rc/1.24"

# Navigate to repo
Set-Location $repoPath

# Fetch the branch with verbose output
Write-Host "Fetching branch $branch..."
git fetch origin $branch --verbose

# List remote branches to verify
Write-Host "`nRemote branches available:"
git branch -r

# Show latest 5 commits on the fetched branch
Write-Host "`nLatest commits on origin/$branch"
git log origin/$branch --oneline --decorate --graph -n 5
