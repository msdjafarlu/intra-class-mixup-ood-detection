# PowerShell script for pushing this project to GitHub
# 1) Create an empty GitHub repository in the browser first.
# 2) Replace YOUR_USERNAME and REPO_NAME below.
# 3) Run this script from the repository root.

git init
git branch -M main

git add README.md requirements.txt .gitignore
git add notebooks/compute_vision_2_80_epochs.ipynb
git add docs/project_report.pdf docs/project_presentation.pdf
git add results/README.md scripts/create_release_notes.md scripts/push_to_github.ps1

git commit -m "Initial release of intra-class mixup OOD project"

git remote add origin https://github.com/YOUR_USERNAME/REPO_NAME.git
git push -u origin main
