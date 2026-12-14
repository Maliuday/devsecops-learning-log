# Day 13 – Secrets Management

## 1. What is Secrets Management?

Secrets Management means securely storing, accessing, managing, and protecting sensitive information used by applications.

Examples of secrets:
- Database passwords
- API keys
- AWS Access Keys
- Authentication tokens
- SSH private keys
- Application credentials

**Simple example:**

An application needs a database password to connect to a database. We should not write that password directly inside the source code.

Instead, we store it securely and allow the application to access it when required.

## 2. Why is Secrets Management important?

If secrets are exposed:
- Attackers may access databases.
- AWS resources may be misused.
- Private user information may be exposed.
- Unauthorized actions may happen.
- The organization may face financial and security risks.

**Main rule: Never hardcode secrets or commit real secrets to GitHub.**

## 3. What is an Environment Variable?

An environment variable is a key-value pair used to provide configuration information to an application.

Example:

```env
DB_HOST=localhost
DB_USER=admin
DB_PASSWORD=example_password
```

Here:
- `DB_HOST` is the variable name.
- `localhost` is its value.
- `DB_PASSWORD` contains sensitive information.

Applications can read environment variables while running.

## 4. What is a .env file?

A `.env` file stores environment variables locally for an application.

Example:

```env
DB_HOST=localhost
DB_USER=devsecops_user
DB_PASSWORD=dummy_password
API_KEY=dummy_api_key
```

**Important:**
- Do not upload `.env` to GitHub.
- Do not share real passwords or API keys.
- Do not treat `.env` as an encrypted vault.
- Protect its file permissions.
- Use only dummy values in practice labs.

## 5. What is .gitignore?

`.gitignore` tells Git which files and folders should not be tracked.

Example:

```gitignore
.env
.env.*
!.env.example
*.pem
*.key
node_modules/
terraform.tfstate
terraform.tfstate.*
.terraform/
```

Explanation:

| Rule | Purpose |
|---|---|
| `.env` | Ignore the local environment file |
| `.env.*` | Ignore other environment-specific files |
| `!.env.example` | Allow the example template |
| `*.pem` | Ignore PEM files |
| `*.key` | Ignore key files |
| `node_modules/` | Ignore Node.js dependencies |
| `terraform.tfstate*` | Ignore Terraform state files |

**Important:** `.gitignore` does not remove files that Git is already tracking. Previously committed secrets need separate remediation.

## 6. Difference between .env and .env.example

| .env | .env.example |
|---|---|
| Contains local configuration and possibly secrets | Contains placeholder values |
| Must not be committed | Can be committed |
| Used by the application | Helps developers configure the application |
| Must be protected | Must never contain real secrets |

Example `.env.example`:

```env
DB_HOST=localhost
DB_USER=your_database_user
DB_PASSWORD=your_database_password
API_KEY=your_api_key
```

A new developer can copy this template and fill in their own local values.

## 7. How does Git ignore .env?

Flow:

```text
Developer creates .env
        |
        v
.gitignore contains .env
        |
        v
Git checks ignore rules
        |
        v
.env is not tracked
        |
        v
Secret is not included in normal Git commits
```

We can verify this using:

```bash
git check-ignore -v .env
```

## 8. What is Secret Scanning?

Secret Scanning is a security feature that checks repositories for exposed credentials and other supported secret patterns.

It can help detect:
- API keys
- Access tokens
- Database credentials
- Other supported secret types

GitHub provides Secret Scanning to help identify exposed secrets.

## 9. What is Push Protection?

Push Protection helps prevent supported secrets from being pushed to a repository.

Example:

```text
Developer writes code
        |
        v
Developer tries to push
        |
        v
GitHub checks for supported secrets
        |
       / \
      /   \
 Secret   No secret
 found     detected
   |          |
   v          v
Push may    Push can
be blocked  continue
```

**Difference:**

- Secret Scanning detects exposed secrets.
- Push Protection can block supported secrets before they are pushed.

Both features are enabled in our GitHub repository.

## 10. What is Secret Rotation?

Secret Rotation means replacing an existing secret with a new one.

Example:

```text
Old API Key
     |
     v
Generate New API Key
     |
     v
Update Application
     |
     v
Verify Application
     |
     v
Revoke Old API Key
```

Rotation reduces the risk of continued use of an exposed or outdated credential.

## 11. What is AWS Secrets Manager?

AWS Secrets Manager is an AWS service used to securely store, retrieve, manage, and rotate secrets.

Examples:
- Database passwords
- API credentials
- Application secrets

Benefits:
- Centralized secret storage
- Access control using IAM
- Secure retrieval by applications
- Secret rotation support

**Important:** AWS Secrets Manager can incur charges. Check current AWS pricing and billing before creating secrets.

Our AWS practical is pending because the available AWS credit showed $0.00.

## 12. What should we do if a secret is leaked?

Example: A developer accidentally pushes an AWS Access Key to a public GitHub repository.

Incident Response Steps:

1. Immediately disable or revoke the exposed credential.
2. Generate a replacement credential.
3. Update the application or service with the new credential.
4. Check audit logs and usage for unauthorized activity.
5. Investigate the exposure and remove the secret from Git history where appropriate.
6. Enable Secret Scanning and Push Protection.
7. Review the incident and prevent it from happening again.

**Important:** Deleting a secret from the latest file or commit does not automatically remove it from Git history. Also, deleting Git history does not make an already exposed credential safe. Revoke it first.

## 13. Important Security Best Practices

1. Never hardcode passwords or API keys.
2. Never commit `.env` files.
3. Use `.gitignore`.
4. Use `.env.example` with placeholders only.
5. Use least-privilege access.
6. Rotate exposed credentials immediately.
7. Enable GitHub Secret Scanning.
8. Enable Push Protection.
9. Use a dedicated secrets manager for production applications.
10. Never share secrets in screenshots, logs, terminal output, or chat.

## 14. What I Practised

- Created a local `.env` file with dummy values.
- Configured `.gitignore`.
- Verified that `.env` is ignored by Git.
- Created `.env.example`.
- Practised loading environment variables in Node.js using a small command.
- Learned how to protect local environment files using Linux file permissions.
- Checked GitHub Secret Scanning and Push Protection settings.
- Studied secret leak response and secret rotation.

## 15. Practical Status

| Practical | Status |
|---|---|
| Local `.env` creation | Completed |
| `.gitignore` verification | Completed |
| `.env.example` creation | Completed |
| Node.js environment variable loading | Completed |
| GitHub Secret Scanning | Enabled |
| GitHub Push Protection | Enabled |
| AWS Secrets Manager practical | Pending – billing check required |

## 16. Final Summary

Secrets Management is an important part of DevSecOps.

We must protect passwords, API keys, tokens, and other sensitive information. We should never hardcode secrets or push them to GitHub.

For local development, we can use
