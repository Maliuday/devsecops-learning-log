# Day 15 – OWASP Top 10:2025

## 1. What is OWASP?

OWASP stands for Open Worldwide Application Security Project. It is a global community that publishes guidance and tools to improve software and web application security.

The OWASP Top 10 is an awareness document. It highlights important web application security risk categories. It is not a complete security checklist and it does not guarantee that an application is secure.

**Why should a DevSecOps engineer learn it?**
- To understand common application security risks.
- To identify weaknesses during development and deployment.
- To add security checks to CI/CD pipelines.
- To communicate risks clearly to developers and operations teams.

## 2. OWASP Top 10:2025 – All categories

| ID | Category | Simple meaning |
|---|---|---|
| A01 | Broken Access Control | A user can access data or actions they are not allowed to access. |
| A02 | Security Misconfiguration | Security settings are missing or configured incorrectly. |
| A03 | Software Supply Chain Failures | Risks exist in dependencies, build systems, tools, or software delivery. |
| A04 | Cryptographic Failures | Sensitive data is not properly protected using cryptography. |
| A05 | Injection | Untrusted input changes the meaning of a command or query. |
| A06 | Insecure Design | Security was not properly considered when the application was designed. |
| A07 | Authentication Failures | The application does not correctly verify a user's identity or manage sessions. |
| A08 | Software or Data Integrity Failures | The application trusts software or data without verifying its integrity. |
| A09 | Security Logging & Alerting Failures | Important security events are not recorded or alerts are not generated. |
| A10 | Mishandling of Exceptional Conditions | Errors and unusual conditions are handled unsafely. |

## 3. A01 – Broken Access Control

**Meaning:** A user can access information or perform actions outside their permissions.

**Example:** User A is allowed to view their own profile. They change an ID in a URL and can view User B's private profile. This is an example of an insecure direct object reference (IDOR).

**Why it happens:**
- Authorization is not checked on the server.
- The application trusts user-supplied IDs.
- Admin routes are not protected.
- Access rules are applied only in the user interface.

**Prevention:**
- Check authorization on every protected server request.
- Apply deny-by-default rules.
- Give users only the permissions they need (least privilege).
- Verify that the requested object belongs to the current user.
- Test normal-user and administrator permissions separately.

**Remember:** Authentication asks “Who are you?” Authorization asks “What are you allowed to do?”

## 4. A02 – Security Misconfiguration

**Meaning:** An application, server, cloud service, or framework has unsafe or incomplete security settings.

**Examples:**
- Debug mode is enabled in production.
- Default passwords are not changed.
- Unnecessary ports or services are exposed.
- An S3 bucket is accidentally public.
- Detailed internal errors are shown to users.

**Prevention:**
- Use secure configuration defaults.
- Disable debug mode in production.
- Remove unused services and close unnecessary ports.
- Review cloud access and storage permissions.
- Keep software and configuration updated.
- Scan infrastructure configuration and container images.

**Project connection:** Our Dockerfile uses a production stage and a non-root user. Our `.gitignore` excludes local environment files and Terraform state. These are useful controls, but they do not prove the entire application is secure.

## 5. A03 – Software Supply Chain Failures

**Meaning:** Risks in software dependencies, package registries, source code, build tools, CI/CD actions, or the process used to deliver software.

**Examples:**
- A project uses a vulnerable or malicious package.
- A CI/CD workflow uses an untrusted action.
- A dependency is taken from an untrusted source.
- A build pipeline has excessive permissions.

**Prevention:**
- Review dependencies and use lockfiles.
- Run dependency and container scans.
- Use Dependabot to identify dependency updates.
- Pin third-party GitHub Actions to verified full commit SHAs.
- Use least-privilege workflow permissions.
- Protect build artifacts and release processes.

**Project connection:** We created `package-lock.json`, configured Dependabot, used Trivy scans, and pinned the actions in `ci.yml` to commit SHAs. These checks reduce risk but do not guarantee that every dependency or tool is safe.

## 6. A04 – Cryptographic Failures

**Meaning:** Sensitive information is exposed because encryption, hashing, key handling, or transport protection is weak or incorrectly used.

**Examples:**
- Sending passwords over plain HTTP.
- Storing passwords as plain text.
- Using weak or outdated cryptographic algorithms.
- Committing private keys or encryption secrets to Git.

**Prevention:**
- Use HTTPS/TLS for data in transit.
- Use a suitable password-hashing algorithm such as Argon2id or bcrypt.
- Use approved, modern cryptographic algorithms and libraries.
- Protect encryption keys and rotate exposed keys.
- Store secrets in an appropriate secret manager.
- Avoid logging sensitive information.

**Important:** Password hashing and encryption are different. Passwords should normally be stored using a password-hashing function, not reversible encryption.

## 7. A05 – Injection

**Meaning:** Untrusted input is interpreted as part of a command or query instead of being treated only as data.

**Example:** SQL injection can happen when an application builds SQL by directly concatenating user input into a query.

Unsafe conceptual example:

```sql
SELECT * FROM users WHERE username = 'USER_INPUT';
```

If input is inserted without safe handling, an attacker may alter the query's meaning.

**Prevention:**
- Use parameterized queries or prepared statements.
- Validate input on the server.
- Use safe APIs and ORM features correctly.
- Apply least privilege to database accounts.
- Avoid exposing detailed database errors.

**Remember:** Do not build SQL commands by directly joining untrusted user input.

## 8. A06 – Insecure Design

**Meaning:** Security requirements and abuse scenarios were not considered properly while designing the application.

**Examples:**
- No limit on repeated login attempts.
- An unsafe password-reset design.
- A money-transfer feature has no appropriate verification or limits.
- Sensitive operations have no authorization checks.

**Prevention:**
- Define security requirements before implementation.
- Perform threat modelling.
- Think about how features could be abused.
- Add rate limits and appropriate verification.
- Use secure design patterns and review high-risk workflows.

**Remember:** Secure coding cannot fully repair a fundamentally insecure design.

## 9. A07 – Authentication Failures

**Meaning:** The application does not correctly verify identity or protect authentication and session processes.

**Examples:**
- Weak password handling.
- No protection against repeated login attempts.
- Insecure session tokens.
- Poor logout or session-expiration handling.

**Prevention:**
- Use secure password hashing.
- Enable multi-factor authentication where appropriate.
- Apply login rate limiting.
- Use secure session management.
- Protect session cookies with appropriate flags such as Secure, HttpOnly, and SameSite.
- Expire and invalidate sessions correctly.

## 10. A08 – Software or Data Integrity Failures

**Meaning:** The application trusts software, updates, or important data without verifying that they came from a trusted source and were not changed unexpectedly.

**Examples:**
- Installing an unverified software update.
- Using an altered build artifact.
- Trusting data from an untrusted source.
- A pipeline accepts an artifact without checking its integrity.

**Prevention:**
- Use trusted sources for dependencies and artifacts.
- Verify checksums or digital signatures where available.
- Protect CI/CD pipelines and build permissions.
- Secure release and update processes.
- Track the origin of important build artifacts.

## 11. A09 – Security Logging & Alerting Failures

**Meaning:** Security events are not recorded correctly, monitored, or turned into useful alerts.

**Examples:**
- Repeated failed logins are not recorded.
- Unauthorized access is not logged.
- Suspicious activity creates no alert.
- Logs are incomplete or unavailable during an investigation.

**Prevention:**
- Record important security events.
- Monitor logs and generate alerts for suspicious activity.
- Protect logs against unauthorized modification.
- Restrict access to log data.
- Never log passwords, access tokens, or secret values.
- Keep timestamps and enough context for investigation.

**Difference:**
- Logging = recording an event.
- Alerting = notifying the responsible team about an event that needs attention.

## 12. A10 – Mishandling of Exceptional Conditions

**Meaning:** The application behaves unsafely when an unexpected error or unusual condition occurs.

**Examples:**
- A database outage crashes the application without safe handling.
- An error response reveals internal paths or secrets.
- A failed transaction leaves data in an inconsistent state.
- Uncontrolled retries overload a service.

**Prevention:**
- Handle errors safely and consistently.
- Return generic messages to users and keep appropriate details in protected logs.
- Set timeouts and resource limits.
- Use retries carefully, with limits and backoff where appropriate.
- Clean up resources after failures.
- Keep the system in a safe state when an operation fails.

## 13. Authentication vs Authorization

| Authentication | Authorization |
|---|---|
| Verifies who a user is. | Checks what the user is allowed to do. |
| Example: login with password and MFA. | Example: only an admin can open the admin dashboard. |

A user being logged in does not automatically mean they can access every resource.

## 14. How OWASP connects to our DevSecOps project

| OWASP category | What a DevSecOps engineer can review |
|---|---|
| A01 | Server-side authorization and access rules |
| A02 | Docker, server, cloud, and application configuration |
| A03 | Dependencies, lockfiles, GitHub Actions, Trivy scans |
| A04 | TLS, password storage, encryption keys, secrets |
| A05 | Input validation and parameterized database queries |
| A06 | Threat modelling and secure feature design |
| A07 | Login, MFA, sessions, and authentication controls |
| A08 | Build artifact integrity, trusted sources, signatures |
| A09 | Security logs, monitoring, and alerts |
| A10 | Error handling, timeouts, retries, and safe failure behavior |

**Important project limitation:** Our current small Node.js application does not implement user login, an admin endpoint, or a database. Therefore, some controls (for example authentication, authorization, and SQL injection prevention) cannot be demonstrated in this application yet. Do not claim that these controls have been implemented or tested when they have not.

## 15. Our project security review – observed results

The following results are based on the commands and configuration reviewed during Day 15:

| Check | Observed result |
|---|---|
| Docker multi-stage build | Present |
| Docker runtime user | `USER node` is configured |
| Environment file protection | `.env` is ignored by Git |
| Example environment file | `.env.example` is tracked |
| Private key patterns | `*.pem` and `*.key` are ignored |
| Terraform state | State files are ignored |
| Trivy JSON reports | Added to `.gitignore` during this review |
| GitHub Actions permission | `contents: read` |
| GitHub Actions references | Three actions in `ci.yml` use full commit SHAs |
| Trivy CI severity | `CRITICAL,HIGH` |
| Trivy CI enforcement | `exit-code: '0'`; scan does not fail the workflow based on findings |

**Important:** A scan being configured does not prove that there are no vulnerabilities. Review the actual Trivy findings and remediate applicable issues. With `exit-code: '0'`, the current CI scan is informational/non-blocking.

## 16. Interview questions and short answers

**Q1. What is OWASP?**  
OWASP is a global community that provides resources and guidance to improve application security.

**Q2. What is OWASP Top 10?**  
It is an awareness document describing important web application security risk categories.

**Q3. What is Broken Access Control?**  
It occurs when a user can access data or perform actions outside their permissions.

**Q4. What is Security Misconfiguration?**  
It means security settings are missing, weak, or incorrectly configured.

**Q5. What is a software supply chain?**  
It includes the code, dependencies, tools, build systems, and processes used to create and deliver software.

**Q6. What is SQL Injection?**  
It is an injection attack where untrusted input changes the meaning of a SQL query.

**Q7. What is the difference between authentication and authorization?**  
Authentication verifies identity; authorization checks permissions.

**Q8. Why should passwords be hashed?**  
A suitable password hash helps protect passwords if the password database is exposed.

**Q9. Why are security logs important?**  
They help detect suspicious activity and investigate security incidents.

**Q10. What is least privilege?**  
Give a user, process, or workflow only the permissions it needs.

**Q11. Why pin GitHub Actions to a full commit SHA?**  
It makes the referenced action immutable compared with a movable version tag, reducing unexpected changes from tag movement.

**Q12. Does a green Trivy scan always mean the image is secure?**  
No. Findings, scanner coverage, configuration, and scan policy must be reviewed. In our current workflow, `exit-code: '0'` means findings do not fail the job.

## 17. Five-point revision

1. OWASP Top 10:2025 lists important web application security risk categories.
2. Access control and authentication are different security functions.
3. Secure configuration, dependencies, secrets, and cryptography are important.
4. CI/CD scanning helps identify risks, but findings must be reviewed and fixed.
5. Logging, alerting, and safe error handling help detect and manage failures.

## 18. Day 15 completion checklist

- [ ] Read and understand all ten OWASP categories.
- [ ] Review the project Dockerfile and `.gitignore`.
- [ ] Confirm `.env` is not tracked by Git.
- [ ] Add Trivy JSON reports to `.gitignore`.
- [ ] Review GitHub Actions permissions and SHA-pinned actions.
- [ ] Understand that the current Trivy CI scan is non-blocking.
- [ ] Review actual Trivy findings and document remediation or accepted risks.
- [ ] Complete the 10-question quiz with at least 80%.
- [ ] Save these notes, commands, and self-check in the learning-log repository.

**Status note:** The configuration review items above were observed during this learning session. The actual Trivy findings still need review; do not mark vulnerability remediation complete until it has been done.
