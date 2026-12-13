
#!/bin/bash

# REPO_URL https://github.com/JiveshNage/propeller-react-app

# Propeller GitHub Collaboration Assignment
# Author: Jivesh Nage
# This file documents the commands used for the assignment.

# Step 1: Create React application
npx create-react-app propeller-react-app
cd propeller-react-app

# Step 2: Commit code and create public GitHub repository
git init
git add .
git commit -m "Initial React application setup"
git branch -M master

gh repo create propeller-react-app --public --source=. --remote=origin --push

# Step 3: Create and switch to update_logo branch
git checkout -b update_logo

# Step 4: Replace the existing React logo
curl -fL "https://cdn-ikponof.nitrocdn.com/vGqfYAGlOLDkYkJqZhYIYKEsibdbZnkc/assets/images/optimized/rev-f684a87/www.propelleraero.com/wp-content/uploads/2023/05/footer-logo.svg" -o src/logo.svg

# Step 5: Replace the existing link
sed -i 's|https://reactjs.org|https://www.propelleraero.com/dirtmate/|g' src/App.js

# Verify changes and test application
git status
grep -n 'href=' src/App.js
npm start
# Stop development server using Ctrl+C

# Step 6: Commit and push the changes
git add src/logo.svg src/App.js
git commit -m "Replace React logo and link with Propeller branding"
git push -u origin update_logo

# Step 7: Create a pull request using GitHub CLI
gh pr create --base master --head update_logo --title "Update logo and link to Propeller" --body "Replace the default React logo with the Propeller logo and update the link to the DirtMate page."

# Step 8: Merge the pull request using GitHub CLI
gh pr merge update_logo --merge

# Synchronize local master branch
git checkout master
git pull origin master

# Verify the merged changes
git --no-pager diff
gh pr list --state merged
gh pr view 1
git log --oneline --graph --all
  