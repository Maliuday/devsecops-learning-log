# Day 13 – Secrets Management Commands

This file contains the commands used during the Secrets Management practical, their purpose, and expected results.

## 1. Navigate to the Project

```bash
cd ~/devsecops-secure-pipeline
```

Purpose: Navigate to the final project repository.

## 2. View Project Files

```bash
ls -la
```

Purpose: List all files, including hidden files such as `.env` and `.gitignore`.

## 3. View .gitignore

```bash
cat .gitignore
```

Purpose: Check which files Git should ignore.

Expected rules include:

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
```

## 4. Create a Local .env File

```bash
nano .env
```

Example dummy values:

```env
DB_HOST=localhost
DB_USER=devsecops_user
DB_PASSWORD=dummy_password_123
API_KEY=dummy_api_key_456
```

Purpose: Store local environment variables.

Save:
- Ctrl + O
- Enter
- Ctrl + X

Never use real production credentials in this practice.

## 5. Verify .env Exists

```bash
ls -la .env
```

Purpose: Confirm that the file exists.

## 6. Verify Git Ignores .env

```bash
git check-ignore -v .env
```

Expected output format:

```text
.gitignore:1:.env .env
```

Purpose: Confirm which `.gitignore` rule ignores the file.

## 7. Check Git Status

```bash
git status --short
```

Purpose: Check uncommitted changes.

Expected result: `.env` should not appear in Git status if it is ignored and not already tracked.

## 8. Create .env.example

```bash
nano .env.example
```

Example content:

```env
DB_HOST=localhost
DB_USER=your_database_user
DB_PASSWORD=your_database_password
API_KEY=your_api_key
```

Purpose: Provide a safe configuration template without actual credentials.

## 9. Verify .env.example

```bash
cat .env.example
```

Purpose: View the example configuration.

Never put real passwords or API keys in this file.

## 10. Protect .env File Permissions

```bash
chmod 600 .env
```

Purpose: Give read and write permissions only to the file owner.

Verify:

```bash
ls -l .env
```

Expected permission:

```text
-rw-------
```

## 11. Load Environment Variables in Node.js

The installed Node.js version did not support the `--env-file` option.

We therefore practised loading dummy environment variables using Node.js:

```bash
node -e 'require("fs").readFileSync(".env","utf8").split(/\r?\n/).forEach(line => { const [key,...value] = line.split("="); if(key && value.length) process.env[key.trim()] = value.join("=").trim(); }); console.log("DB_HOST:",process.env.DB_HOST); console.log("DB_PASSWORD loaded:",Boolean(process.env.DB_PASSWORD)); console.log("API_KEY loaded:",Boolean(process.env.API_KEY));'
```

Expected output:

```text
DB_HOST: localhost
DB_PASSWORD loaded: true
API_KEY loaded: true
```

Purpose:
- Read the `.env` file.
- Load its values into `process.env`.
- Confirm whether variables exist without printing sensitive values.

Note: This is a simple learning example, not a complete production-grade `.env` parser. In real applications, use a properly maintained environment-loading solution or supported Node.js features.

## 12. Check GitHub Secret Scanning

Open:

https://github.com/Maliuday/devsecops-secure-pipeline/security/secret-scanning

Purpose: Review repository secret-scanning alerts.

## 13. Check GitHub Security Settings

Open:

https://github.com/Maliuday/devsecops-secure-pipeline/settings/security_analysis

Verify:
- Secret Scanning
- Push Protection

Both were enabled in our repository.

## 14. Commit the Safe Example File

Run from the final project repository:

```bash
git add .env.example
git commit -m "Add safe environment example"
git push
```

Purpose: Upload the safe example template.

Never run `git add .env`.

## 15. Return to Learning Log

```bash
cd ~/devsecops-learning-log/Day-13-Secrets-Management
```

Purpose: Navigate to the Day 13 documentation folder.

## 16. Useful Git Commands

```bash
git status
```

Shows working tree status.

```bash
git diff
```

Shows unstaged changes.

```bash
git diff --cached
```

Shows staged changes.

```bash
git log --oneline -5
```

Shows the latest five commits.

## Security Warning

- Never print actual secrets in terminal output.
- Never paste passwords, tokens, or AWS keys into GitHub or chat.
- If a real secret is exposed, revoke it immediately.
- `.gitignore` does not remove secrets already tracked by Git.
- AWS Secrets Manager practical is pending until billing and cost are checked.
