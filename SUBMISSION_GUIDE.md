# Submission Guide — Start from zero

This package is a project starter. Complete the steps below on your own Windows computer using Ubuntu on WSL. Replace every item marked as live evidence with output captured from your own machine/accounts.

## 1. Install and open the tools

1. Install Git for Windows: https://git-scm.com/download/win
2. Install Visual Studio Code: https://code.visualstudio.com/
3. Install Ubuntu through WSL. In Windows PowerShell (Administrator), run `wsl --install`, then restart if Windows asks. Open Ubuntu from the Start menu and create your Linux username/password.
4. In Ubuntu, install tools:

```bash
sudo apt update
sudo apt install git curl jq python3 -y
```

## 2. Put the project in your Ubuntu home directory

Extract the ZIP into your Windows Downloads folder, then in Ubuntu use (adjust the path if needed):

```bash
cp -r /mnt/c/Users/YOUR_WINDOWS_USERNAME/Downloads/DeveloperPortfolio "$HOME/"
cd "$HOME/DeveloperPortfolio"
code .
```

If `code .` is unavailable, open VS Code and choose **File → Open Folder**, then open the project through the WSL path.

Configure Git once:

```bash
git config --global user.name "Kartik Singh"
git config --global user.email "YOUR_GITHUB_NOREPLY_EMAIL"
```

Use the email configured for GitHub (or your GitHub noreply address); do not put it in the public resume if you want it blank.

## 3. Q1 — Capture your real system profile

Run from the repository root:

```bash
lscpu
free -h
lsblk -o NAME,SIZE,TYPE,ROTA,MODEL
cat /etc/os-release
uname -a
```

Use the output to fill `Linux/system_profile.md`. For WSL, physical disk type may not be exposed; state that rather than guessing.

Capture the required command output:

```bash
{
  echo '===== ls -la ~ ====='
  ls -la ~
  echo
  echo '===== ps aux | head -10 ====='
  ps aux | head -10
  echo
  echo '===== df -h ====='
  df -h
  echo
  echo '===== free -h ====='
  free -h
} > Linux/commands_output.txt
```

Take a screenshot of the terminal showing these commands/results and save as `Screenshots/linux_commands.png`.

## 4. Q2 — Run and test both scripts

```bash
chmod +x ShellScripts/sysinfo.sh ShellScripts/backup.sh
./ShellScripts/sysinfo.sh
./ShellScripts/sysinfo.sh > ShellScripts/sysinfo_output.txt
./ShellScripts/backup.sh
```

The last command should print the usage message because no folder was supplied. Now test a missing folder and a real folder:

```bash
./ShellScripts/backup.sh "$HOME/no-such-folder"
./ShellScripts/backup.sh "$HOME/DeveloperPortfolio"
```

Take a screenshot showing the successful backup message and save it exactly as `Screenshots/backup_demo.png`.

## 5. Q3 — Fetch real API responses

Make sure you are online and run:

```bash
curl -fL https://api.github.com/users/kartiksin -o API/github_profile.json
jq '{name: .name, repos: .public_repos, followers: .followers, joined: .created_at}' API/github_profile.json

curl -fL https://jsonplaceholder.typicode.com/posts -o API/sample_posts.json
jq 'length' API/sample_posts.json

curl -s -o /dev/null -w '%{http_code}\n' https://api.github.com/users/kartiksin
curl -s -o /dev/null -w '%{http_code}\n' https://jsonplaceholder.typicode.com/posts
```

Check that both JSON files contain valid data. Capture terminal evidence as `Screenshots/api_github.png` and `Screenshots/api_jsonplaceholder.png`.

## 6. Q4 — Resume and profiles

- Review `Portfolio/resume_content.md`. The included one-page `Portfolio/resume.pdf` is a starter resume; add only accurate achievements and education details.
- Review `Portfolio/learning_roadmap.md`.
- Update your GitHub profile bio and skills. Create a profile README repository named exactly `kartiksin`, then pin `DeveloperPortfolio`.
- Update LinkedIn headline, education, skills, and add DeveloperPortfolio as a project.
- Take your own screenshots and save as `Screenshots/github_profile.png` and `Screenshots/linkedin_profile.png`.

## 7. GitHub repository and commits

Create a **public** GitHub repository named exactly `DeveloperPortfolio`. Do not initialize it with a README if you are pushing this existing folder, to avoid an unrelated-history conflict.

From this folder:

```bash
git init
git branch -M main
git add README.md .gitignore SUBMISSION_GUIDE.md
git commit -m "chore: create portfolio repository structure"
git remote add origin https://github.com/kartiksin/DeveloperPortfolio.git
git push -u origin main
```

Then complete and commit each section separately:

```bash
git add Linux/
git commit -m "docs: add Linux system profile and command outputs"
git push

git add ShellScripts/
git commit -m "feat: add Bash system report and backup scripts"
git push

git add API/
git commit -m "data: add GitHub and JSONPlaceholder API evidence"
git push

git add Portfolio/
git commit -m "docs: add resume and AI ML learning roadmap"
git push

git add Screenshots/
git commit -m "docs: add capstone evidence screenshots"
git push

git add index.html
git commit -m "feat: add GitHub Pages portfolio website"
git push
```

Add further commits when you make real improvements. The assignment requires at least 8 meaningful commits. Check with:

```bash
git log --oneline
```

## 8. Publish the website

On GitHub open **DeveloperPortfolio → Settings → Pages**. Under Build and deployment select **Deploy from a branch**, choose branch `main` and folder `/(root)`, then Save. Wait for deployment and open:

`https://kartiksin.github.io/DeveloperPortfolio/`

Capture a browser screenshot as `Screenshots/portfolio_website.png`.

## 9. Final checks

- All required folders and files are visible in the public repository.
- Both scripts are executable and tested.
- `commands_output.txt` contains real command output, not instructions.
- API JSON files contain live responses.
- `system_profile.md` contains your actual machine specifications.
- All required screenshots are genuine and readable.
- `git log --oneline` shows at least 8 meaningful commits.
- GitHub Pages site opens.
- Prepare the final PDF report with screenshots and submit it along with the GitHub URL on the college portal.

**Never upload passwords, access tokens, `.env` files, or private account information.**
