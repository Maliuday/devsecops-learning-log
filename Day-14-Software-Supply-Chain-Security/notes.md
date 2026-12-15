# Day 14 – Software Supply Chain Security

## 1. What is Software Supply Chain Security?

A software application is not made only from the code written by a developer. It may also use:

- External libraries and packages
- Docker base images
- Operating system packages
- GitHub Actions
- Build tools and deployment tools

All these parts are included in the software supply chain.

Software Supply Chain Security means protecting these parts from known vulnerabilities, unsafe changes, exposed secrets, and incorrect configurations.

### Why do we need it?

An application may contain secure code but still become unsafe because one of its dependencies or Docker base images has a known vulnerability.

We check the complete supply chain to reduce this risk.

## 2. Dependencies

A dependency is an external package or library that an application uses.

Example: A Node.js application may use packages installed through npm.

### package.json

`package.json` stores project information, scripts, and the dependencies required by the project.

### package-lock.json

`package-lock.json` records the exact dependency versions and dependency tree selected by npm.

It helps different computers install a consistent set of packages.

### Why do we use a lock file?

Without a lock file, dependency versions may change between installations. A lock file helps make installations repeatable.

### Useful commands

```bash
npm install
npm install --package-lock-only
npm audit
npm audit --json
```

- `npm install` installs project dependencies and updates the lock file.
- `npm install --package-lock-only` creates or updates the lock file without installing packages into `node_modules`.
- `npm audit` checks npm dependencies against known security advisories.
- `npm audit --json` prints the audit result as JSON.

### Important point

Our project currently has no external npm dependencies. The audit result showed zero vulnerabilities. This means npm did not find a known vulnerable dependency in the current dependency tree. It does not prove that the whole application is completely secure.

## 3. npm Audit

`npm audit` checks the project's npm dependency tree for known security vulnerabilities.

It can show:

- Package name
- Installed version
- Vulnerability information
- Severity
- Available fix information

### Why do we use it?

A vulnerable package can introduce a security weakness into our application, even if our own code looks correct.

We should review the affected package, installed version, severity, fixed version, and whether the vulnerable code is used by our application.

Do not blindly run updates or ignore findings without understanding their impact.

## 4. Dependabot

Dependabot is a GitHub feature that checks supported package ecosystems for dependency updates and security advisories.

When an update is available, Dependabot can create a pull request.

### Why do we use Dependabot?

- It helps us notice outdated dependencies.
- It can suggest security updates.
- It reduces the need to check every package manually.

### Configuration used in this project

File: `.github/dependabot.yml`

```yaml
version: 2

updates:
  - package-ecosystem: "npm"
    directory: "/"
    schedule:
      interval: "weekly"
```

Explanation:

- `version: 2` selects the Dependabot configuration format.
- `package-ecosystem: "npm"` tells Dependabot to check npm dependencies.
- `directory: "/"` points to the repository root.
- `interval: "weekly"` schedules a weekly check.

Dependabot configuration does not mean every update is automatically safe. Review and test its pull requests before merging them.

## 5. Code Scanning and CodeQL

Code scanning checks source code for possible security weaknesses.

CodeQL is GitHub's semantic code analysis engine. It analyses code and uses security queries to identify patterns that may represent vulnerabilities.

Examples of issue types that CodeQL may detect include some forms of:

- SQL injection
- Cross-site scripting (XSS)
- Path traversal
- Insecure data handling

Detection depends on the language, query coverage, and code context. A clean scan does not guarantee that the application has no security problems.

### CodeQL workflow

File: `.github/workflows/codeql.yml`

The workflow is configured to run on:

- Pushes to the `main` branch
- Pull requests targeting `main`
- A weekly scheduled scan

It initializes CodeQL for JavaScript/TypeScript and uploads the analysis results to GitHub code scanning.

### Why do we use CodeQL?

It helps developers find possible security problems during development instead of waiting until after deployment.

## 6. Trivy

Trivy is an open-source security scanner.

It can scan:

- Filesystems and project directories
- Dependencies
- Container images
- Configuration files
- Secrets and other security issues

### Why do we use Trivy?

An application may use a Docker base image or operating system package that has a known vulnerability. Trivy helps identify such issues.

### Filesystem scan

```bash
trivy fs --scanners vuln,secret,misconfig .
```

Meaning:

- `fs` scans the current filesystem/project.
- `vuln` checks for known vulnerabilities.
- `secret` checks for possible exposed secrets.
- `misconfig` checks supported configuration files for misconfigurations.
- `.` means the current directory.

### Save a JSON report

```bash
trivy fs --scanners vuln,secret,misconfig --format json --output trivy-fs-report.json .
```

The JSON report may contain sensitive finding details. Keep it local unless it has been reviewed and is safe to share.

### Build a Docker image

```bash
docker build -t devsecops-app:day14 .
```

This builds the project image and gives it the name `devsecops-app:day14`.

### Scan a Docker image

```bash
trivy image devsecops-app:day14
```

This checks the image, including supported operating system packages and libraries, for known vulnerabilities.

### Save an image scan report

```bash
trivy image --format json --output trivy-image-report.json devsecops-app:day14
```

Keep reports local until reviewed. Do not publish reports that contain secret values or sensitive information.

## 7. CVE and Severity

### What is a CVE?

CVE means Common Vulnerabilities and Exposures. It is a public identifier used to refer to a known security vulnerability.

### Severity levels

- CRITICAL – Very serious risk that needs urgent investigation.
- HIGH – Serious risk that should be prioritised.
- MEDIUM – Moderate risk that should be reviewed.
- LOW – Lower risk, but still worth understanding.
- UNKNOWN – Severity is not classified by the source.

Severity is useful for prioritisation, but it is not the only factor. Check whether the affected package is present, whether the vulnerable code path is reachable, whether a fix exists, and how the application is used.

### What should we do when a vulnerability is found?

1. Identify the affected package or component.
2. Check the CVE details and installed version.
3. Check whether a fixed version is available.
4. Understand whether the issue affects our application.
5. Update or replace the affected component safely.
6. Rebuild and rescan.
7. Record the result.

Do not hide or suppress a finding just to make the scan green.

## 8. GitHub Actions Security

GitHub Actions runs automated workflows for tasks such as testing, building, and security scanning.

### Least privilege

A workflow should receive only the permissions it needs.

Our CI workflow includes:

```yaml
permissions:
  contents: read
```

This grants read access to repository contents. Other permissions should be added only when a job needs them.

### Pinning Actions to a commit SHA

A GitHub Action can be referenced by a version tag, such as `@v4`, or by a full commit SHA.

A full commit SHA identifies an exact revision. Pinning to a verified SHA makes the action reference more predictable than using a moving branch or tag.

Always obtain the SHA from the official action repository and review updates when maintaining pinned actions.

### Trivy in CI

Our CI workflow builds the Docker image and runs Trivy against it.

The current setting is:

```yaml
severity: CRITICAL,HIGH
exit-code: '0'
```

This selects Critical and High findings, but `exit-code: '0'` means those findings do not make this Trivy step fail the pipeline. It is currently reporting-only, not a blocking security gate.

After reviewing and addressing existing findings, the team can decide whether to use `exit-code: '1'` to fail the pipeline when matching findings are detected.

## 9. Tools – Quick Comparison

| Tool | Main purpose |
|---|---|
| npm audit | Checks npm dependencies for known vulnerabilities |
| Dependabot | Finds dependency updates and can open update pull requests |
| CodeQL | Analyses source code for possible security weaknesses |
| Trivy filesystem scan | Scans project files, dependencies, secrets, and supported configurations |
| Trivy image scan | Scans container images for known vulnerabilities |
| GitHub Actions | Automates build and security workflows |

## 10. What We Practised in This Project

In `devsecops-secure-pipeline`, we:

- Created `package-lock.json`.
- Ran `npm audit` and reviewed its summary.
- Added `.github/dependabot.yml` for weekly npm checks.
- Added a CodeQL workflow for JavaScript/TypeScript.
- Installed Trivy in Ubuntu.
- Ran a Trivy filesystem scan.
- Built a Docker image for scanning.
- Ran a Trivy image scan.
- Updated the CI workflow with limited repository permissions.
- Pinned the referenced GitHub Actions to commit SHAs.
- Pushed the workflow changes to GitHub.
- Checked that the GitHub Actions workflows completed successfully.

### Important practical status

A successful workflow run means the configured jobs completed successfully. It does not prove that the application has zero vulnerabilities.

The local Trivy findings must be reviewed and any applicable issues must be fixed or documented. The current CI Trivy setting uses `exit-code: '0'`, so High and Critical findings do not currently block the pipeline.

Dependabot configuration was added and pushed. Confirm its alerts and update behaviour in the repository's Security settings.

## 11. Interview Questions and Answers

### Q1. What is Software Supply Chain Security?

It is the process of protecting all parts used to build and deliver software, such as source code, dependencies, container images, and build tools.

### Q2. What is a dependency?

A dependency is an external package or library that an application needs to work.

### Q3. What is the purpose of package-lock.json?

It records exact dependency versions so installations are more consistent across different systems.

### Q4. What does npm audit do?

It checks npm dependencies for known security vulnerabilities.

### Q5. What is Dependabot?

Dependabot checks supported dependencies for updates and can create pull requests for those updates.

### Q6. What is CodeQL?

CodeQL is a code analysis engine used by GitHub to identify possible security weaknesses in source code.

### Q7. What is Trivy?

Trivy is an open-source scanner that can check filesystems, dependencies, container images, secrets, and supported configuration files.

### Q8. What is a CVE?

CVE is a public identifier for a known security vulnerability.

### Q9. What is the difference between npm audit and Trivy?

npm audit checks the npm dependency tree. Trivy can scan a wider range of targets, including project files and container images.

### Q10. What is least privilege?

Least privilege means giving a user, application, or workflow only the minimum permissions needed for its task.

### Q11. Why pin GitHub Actions to a SHA?

A full commit SHA identifies an exact revision of an action and avoids relying on a moving branch or tag.

### Q12. Does a green security pipeline mean the application is completely secure?

No. A green pipeline means the configured checks passed. Scanners have limitations, so findings and application risks still need human review.

## 12. Five Things to Remember

1. Keep dependencies updated and review security advisories.
2. Use a lock file for repeatable dependency installation.
3. Use Dependabot to monitor dependency updates.
4. Use CodeQL and Trivy for different types of security checks.
5. Review vulnerabilities and fix applicable issues; do not ignore them just to get a green pipeline.

## Day 14 Completion Status

- [x] Created `package-lock.json`.
- [x] Ran `npm audit`.
- [x] Added Dependabot configuration.
- [x] Added CodeQL workflow.
- [x] Installed Trivy.
- [x] Ran Trivy filesystem scan.
- [x] Built the Docker image for scanning.
- [x] Ran Trivy image scan.
- [x] Added least-privilege permissions to the CI workflow.
- [x] Pinned the configured GitHub Actions to commit SHAs.
- [x] Pushed the changes to GitHub.
- [x] Confirmed the GitHub Actions workflows completed successfully.
- [ ] Review the actual Trivy findings and document any required remediation.
- [ ] Confirm Dependabot alerts and update behaviour in GitHub Security settings.

**Status:** Main Day 14 practicals and documentation are prepared. Vulnerability remediation and final GitHub Security settings verification remain follow-up checks.
