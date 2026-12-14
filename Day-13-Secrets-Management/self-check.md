# Day 13 – Secrets Management Self-Check

## Part 1: Practical Checklist

Mark each task only after completing and verifying it.

- [x] Created a local `.env` file with dummy values.
- [x] Added `.env` to `.gitignore`.
- [x] Verified `.env` using `git check-ignore -v`.
- [x] Created `.env.example`.
- [x] Practised loading environment variables using Node.js.
- [x] Verified `.env` file permission using `chmod 600`.
- [x] Checked GitHub Secret Scanning settings.
- [x] Verified GitHub Push Protection is enabled.
- [x] Confirmed safe `.env.example` contains placeholders only.
- [x] Committed and pushed the corrected `.env.example`.
- [x] Practised AWS Secrets Manager.

Note: The AWS practical is pending because the available AWS credit showed $0.00. Do not create billable resources until costs are checked and approved.

## Part 2: Concept Questions and Answers

### Q1. What is Secrets Management?

Answer:

Secrets Management is the process of securely storing, accessing, managing, and protecting sensitive information such as passwords, API keys, and tokens.

### Q2. What is a secret?

Answer:

A secret is sensitive information used to authenticate or authorize access to an application or service.

Examples include passwords, API keys, and access tokens.

### Q3. Why should we never commit a .env file?

Answer:

A `.env` file may contain sensitive information. If it is committed to a public repository, attackers may access those credentials and misuse them.

### Q4. What is the purpose of .gitignore?

Answer:

`.gitignore` tells Git which files and directories should not be tracked.

For example, we add `.env` to `.gitignore` to prevent accidental commits.

### Q5. What is the difference between .env and .env.example?

Answer:

`.env` contains local configuration and possibly sensitive values. `.env.example` contains placeholder values and explains which environment variables are required.

### Q6. What is an environment variable?

Answer:

An environment variable is a key-value pair used to provide configuration information to an application at runtime.

### Q7. What is Secret Scanning?

Answer:

Secret Scanning checks repositories for supported exposed credentials and alerts developers when it detects them.

### Q8. What is Push Protection?

Answer:

Push Protection helps block supported secrets from being pushed to GitHub repositories.

### Q9. What is Secret Rotation?

Answer:

Secret Rotation means replacing an existing secret with a new one and updating the application to use the new credential.

### Q10. What is AWS Secrets Manager?

Answer:

AWS Secrets Manager is an AWS service used to securely store, retrieve, manage, and rotate sensitive information such as database passwords and API credentials.

### Q11. What is least privilege?

Answer:

Least privilege means giving a user, application, or service only the minimum permissions required to perform its task.

### Q12. What will you do if an API key is accidentally pushed to GitHub?

Answer:

First, I will revoke the exposed API key. Then I will generate a new key, update the application, check audit logs for unauthorized activity, investigate the exposure, and remove the secret from Git history where appropriate. I will also enable Secret Scanning and Push Protection.

## Part 3: Practical Understanding

### Q13. Why is .gitignore not enough to protect a secret?

Answer:

`.gitignore` prevents untracked files from being added to Git. However, it does not remove files that are already tracked or committed.

### Q14. Does deleting an exposed API key from GitHub make it safe?

Answer:

No. The key may still exist in Git history, forks, clones, or logs. We must revoke or rotate the exposed credential immediately.

### Q15. Is .env an encrypted file?

Answer:

No. `.env` is a normal text file. It is not encrypted automatically. We must protect its permissions and never upload it to GitHub.

### Q16. Why do we use .env.example?

Answer:

It provides a template showing which environment variables are required without exposing actual passwords or API keys.

## Part 4: Interview Questions

### Q17. How do you manage secrets in a DevSecOps project?

Answer:

I avoid hardcoding secrets in source code. For local development, I use environment variables and `.env` files excluded through `.gitignore`. For production, I prefer a dedicated secrets management service with proper access control.

### Q18. What is the difference between Secret Scanning and Push Protection?

Answer:

Secret Scanning detects supported exposed secrets in repositories. Push Protection helps prevent supported secrets from being pushed in the first place.

### Q19. Why is AWS Secrets Manager useful?

Answer:

It provides centralized storage and controlled access to application secrets. It also supports secret retrieval and rotation.

### Q20. What is the first action after discovering a leaked credential?

Answer:

Immediately revoke or disable the compromised credential to prevent further unauthorized access.

## Part 5: Final Revision

Remember these five rules:

1. Never hardcode secrets.
2. Never commit `.env`.
3. Use `.gitignore` and `.env.example`.
4. Enable Secret Scanning and Push Protection.
5. Revoke and rotate compromised credentials immediately.

## Day 13 Completion Status

Theory: Studied.

Local practical: Practised.

GitHub security settings: Enabled.

Documentation: Created.

AWS Secrets Manager hands-on: Pending due to billing verification.

Final status: Complete the remaining unchecked tasks before marking Day 13 fully completed.
