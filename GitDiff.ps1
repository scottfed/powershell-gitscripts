cls
# Define variables
$repoUrl = "https://7imdevops@dev.azure.com/7imdevops/OnPrem/_git/DatabaseProjects"
$localPath = "D:\temp\Gittest\DatabaseProjects"
$branch1 = "refs/heads/RC/1.24"
$branch2 = "refs/heads/RC/11.60"
$subFolder = "DatabaseProjects"

# Check if repo exists locally
if (!(Test-Path $localPath)) {
    Write-Host "Cloning repository..."
    git clone $repoUrl #$localPath
}

# Change to repo directory
Set-Location $localPath

# Fetch both branches
Write-Host "Fetching branches..."
git fetch origin $branch1 $branch2

# Show changed files in the specified folder
Write-Host "Files changed between $branch1 and $branch2 in $subFolder"
git diff --name-only origin/$branch1 origin/$branch2 -- $subFolder



# Variables
#$repoPath = "C:\Git\DatabaseProjects"
#$branch = "rc/1.24"

# Navigate to repo
#Set-Location $repoPath

# Fetch the branch with verbose output
#Write-Host "Fetching branch $branch..."
#git fetch origin $branch --verbose

# List remote branches to verify
#Write-Host "`nRemote branches available:"
#git branch -r

# Show latest 5 commits on the fetched branch
#Write-Host "`nLatest commits on origin/$branch:"
#git log origin/$branch --oneline --decorate --graph -n 5
