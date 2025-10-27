# Script to push only documentation files to your GitHub repo

# Create a temporary directory for clean push
$tempDir = "D:\DotNet\NopCommerce_Docs"
New-Item -ItemType Directory -Force -Path $tempDir | Out-Null

# Copy documentation files
Copy-Item "DATABASE_SETUP_GUIDE.md" $tempDir
Copy-Item "INSTALLATION_COMPLETE.txt" $tempDir  
Copy-Item "INSTALLATION_STATUS.md" $tempDir
Copy-Item "PUSH_TO_GITHUB.md" $tempDir
Copy-Item "QUICK_START.txt" $tempDir
Copy-Item "README_NOPCOMMERCE_SETUP.md" $tempDir
Copy-Item "SETUP_INSTRUCTIONS.md" $tempDir
Copy-Item "GITHUB_PUSH_INSTRUCTIONS.md" $tempDir

# Initialize and push
Set-Location $tempDir
git init
git add .
git commit -m "nopCommerce Setup Documentation"
git branch -M main
git remote add origin https://github.com/mabdullahsiddiqui/nop-commerce.git
git push -u origin main

Write-Host "Documentation pushed successfully!"

