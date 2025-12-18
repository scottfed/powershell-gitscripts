cls
# Navigate to your local repo
$repoPath = "D:\temp\Gittest\DatabaseProjects"
Set-Location $repoPath

# List all remote branches
Write-Host "Listing all remote branches from origin..."
git ls-remote --heads origin | ForEach-Object {
    # Split the output to show branch names clearly
    $parts = $_ -split "`t"
    #Write-Host $parts
    $branchName = $parts[1] -replace "refs/heads/", ""
    Write-Host $branchName
}
