cls
$branch1 = "origin/RC/1.24"
$branch2 = "origin/RC/11.60"

$localPath = "D:\temp\Gittest\DatabaseProjects"

# Change to repo directory
Set-Location $localPath

Write-Host "=== Checking if current folder is a Git repository ===" -ForegroundColor yellow
if (!(Test-Path ".git")) {
    Write-Host "❌ This is not a Git repository. Please cd into your repo folder." -ForegroundColor Red
    exit 1
}

Write-Host "`n=== List of Local Branches ===" -ForegroundColor yellow
git branch
Write-Host "=== End of Local Branches ===" -ForegroundColor yellow

Write-Host "`n=== List of Remote Branches ===" -ForegroundColor yellow
git branch -r
Write-Host "=== End of Remote Branches ===" -ForegroundColor yellow

Write-Host "`n=== Fetching branches from origin ===" -ForegroundColor yellow
Write-Host "Fetching..."
git fetch origin #$branch1 $branch2 > null
Write-Host "=== End of Fetch from origin ===" -ForegroundColor yellow

Write-Host "`n=== Files changed between $branch1 and $branch2 ===" -ForegroundColor yellow

# 
# Uncomment the line below if you want to see a list of the files only
#
git diff --name-only $branch1 $branch2

# 
# Uncomment the line below if you want to see the differences in the files
#
#git diff $branch1 $branch2

Write-Host "=== End of Files changes ===" -ForegroundColor yellow

Write-Host "`n✔ Done."
