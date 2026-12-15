# Day 15 – OWASP Top 10:2025 Commands

These commands are for reviewing the local DevSecOps project. Run them from the project directory unless a command says otherwise.

## 1. Go to the project

```bash
cd ~/devsecops-secure-pipeline
pwd
```

`pwd` prints the current directory so you can confirm that you are in the correct project.

## 2. List project files

```bash
ls -la
```

Shows normal and hidden files. Do not print the contents of `.env`.

## 3. Review Docker security

```bash
cat Dockerfile
```

Look for:
- Separate build and production stages.
- A non-root runtime user such as `USER node`.
- Only required files copied into the final image.

## 4. Review files excluded from Git

```bash
cat .gitignore
```

Important patterns in this project:

```gitignore
.env
.env.*
!.env.example
*.pem
*.key
node_modules/
coverage/
terraform.tfstate
terraform.tfstate.*
.terraform/
trivy-report.json
trivy-fs-report.json
trivy-image-report.json
```

These patterns help prevent local secrets, private keys, Terraform state, and local scan reports from being added to Git. A `.gitignore` rule does not remove a file that is already tracked.

## 5. Check whether environment files are tracked

```bash
git ls-files .env .env.example
```

Expected in this project:
- `.env` should not appear.
- `.env.example` may appear because it contains placeholders, not real credentials.

Never run `cat .env` or paste real secret values into chat.

## 6. Check working-tree changes

```bash
git status --short
```

Common symbols:
- `M` = modified tracked file.
- `??` = untracked file.
- No output = no visible changes in the working tree.

## 7. Review GitHub Actions workflow

```bash
cat .github/workflows/ci.yml
```

Review:
- `permissions: contents: read`
- Third-party actions pinned to full commit SHAs.
- Trivy scans `CRITICAL,HIGH`.
- `exit-code: '0'` means findings do not fail the job.

## 8. Run a local Trivy filesystem scan

```bash
trivy fs --scanners vuln,secret,misconfig .
```

This scans the project filesystem for supported vulnerability, secret, and misconfiguration findings.

## 9. Run a local Trivy image scan

```bash
docker build -t devsecops-app:day15 .
trivy image devsecops-app:day15
```

This builds the local image and scans it. Review the findings; do not assume the image is clean.

Optional JSON reports (keep them local and ignored by Git):

```bash
trivy fs --scanners vuln,secret,misconfig --format json --output trivy-fs-report.json .
trivy image --format json --output trivy-image-report.json devsecops-app:day15
```

## 10. Check npm dependency audit

```bash
npm audit
```

This checks known vulnerabilities in the project's npm dependency tree. A result of zero findings does not prove the whole application is vulnerability-free.

## 11. Git commands for the learning-log repository

```bash
cd ~/devsecops-learning-log
mkdir -p Day-15-OWASP-Top-10-2025
```

After copying `notes.md`, `commands.md`, and `self-check.md` into that folder:

```bash
git status
git add Day-15-OWASP-Top-10-2025/
git commit -m "Add Day 15 OWASP Top 10 2025 documentation"
git push origin main
```

If Git says there is nothing to commit, check `git status` and confirm that the three files are in the correct repository folder.

## Security reminders

- Never commit `.env`, passwords, API keys, private keys, or real tokens.
- Do not upload Trivy JSON reports without reviewing them; they can contain sensitive findings.
- A scan is not a fix. Review, prioritize, remediate, and rescan.
- Do not change Trivy `exit-code` to `1` until the findings and intended CI policy have been reviewed.
