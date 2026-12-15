# Day 14 – Commands Reference

Run these commands from the `devsecops-secure-pipeline` project directory unless a command says otherwise.

## 1. Check project files

```bash
cat app/server.js
cat Dockerfile
ls -la package-lock.json
```

## 2. Create or update the npm lock file

```bash
npm install --package-lock-only
ls -l package-lock.json
```

## 3. Check npm dependencies

```bash
npm audit
npm audit --json
```

To save an audit report locally:

```bash
npm audit --json > npm-audit-report.json
```

## 4. Create Dependabot configuration

```bash
mkdir -p .github
nano .github/dependabot.yml
cat .github/dependabot.yml
```

Configuration:

```yaml
version: 2

updates:
  - package-ecosystem: "npm"
    directory: "/"
    schedule:
      interval: "weekly"
```

## 5. Create CodeQL workflow

```bash
mkdir -p .github/workflows
nano .github/workflows/codeql.yml
cat .github/workflows/codeql.yml
```

## 6. Install Trivy on Ubuntu

```bash
sudo apt-get update
sudo apt-get install -y wget apt-transport-https gnupg

wget -qO - https://aquasecurity.github.io/trivy-repo/deb/public.key | gpg --dearmor | sudo tee /usr/share/keyrings/trivy.gpg > /dev/null

echo "deb [signed-by=/usr/share/keyrings/trivy.gpg] https://aquasecurity.github.io/trivy-repo/deb generic main" | sudo tee -a /etc/apt/sources.list.d/trivy.list

sudo apt-get update
sudo apt-get install -y trivy

trivy --version
```

## 7. Scan the project filesystem

```bash
trivy fs --scanners vuln,secret,misconfig .
```

Save a JSON report locally:

```bash
trivy fs --scanners vuln,secret,misconfig --format json --output trivy-fs-report.json .
```

## 8. Build and scan the Docker image

```bash
docker build -t devsecops-app:day14 .
trivy image devsecops-app:day14
```

Save an image scan report locally:

```bash
trivy image --format json --output trivy-image-report.json devsecops-app:day14
```

## 9. Check the CI workflow

```bash
cat .github/workflows/ci.yml
```

## 10. Check Git status and recent commit

```bash
git status
git log -1 --oneline
```

## 11. Commit and push changes

```bash
git add .
git status
git commit -m "Add Day 14 software supply chain security"
git push origin main
```

Before using `git add .`, inspect `git status` and make sure local reports, `.env` files, credentials, and other sensitive files are not being added.

## Important safety reminders

- Never commit `.env`, access tokens, passwords, private keys, or credentials.
- Review JSON scan reports before sharing them; they may contain sensitive details.
- Do not treat a zero-vulnerability report as proof that the application is completely secure.
- Do not change Trivy to blocking mode until existing findings have been reviewed.
