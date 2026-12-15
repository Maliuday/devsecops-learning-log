# Day 14 – Software Supply Chain Security Self-Check

Mark a task complete only after you have performed and verified it.

## Part 1 – Practical Checklist

- [x] Checked the Node.js application and Dockerfile.
- [x] Created `package-lock.json`.
- [x] Ran `npm audit`.
- [x] Reviewed the npm audit summary.
- [x] Created `.github/dependabot.yml`.
- [x] Added the CodeQL workflow for JavaScript/TypeScript.
- [x] Installed Trivy on Ubuntu.
- [x] Ran a Trivy filesystem scan.
- [x] Built the Docker image for the practical.
- [x] Ran a Trivy Docker image scan.
- [x] Added least-privilege permissions to the CI workflow.
- [x] Pinned the configured GitHub Actions to commit SHAs.
- [x] Pushed the changes to GitHub.
- [x] Confirmed the GitHub Actions workflows completed successfully.

## Part 2 – Follow-up Checks

- [ ] Review the actual Trivy Critical and High findings.
- [ ] Check whether affected packages have fixed versions.
- [ ] Fix applicable vulnerabilities and run the scans again.
- [ ] Verify Dependabot alerts and update behaviour in GitHub Security settings.
- [ ] Confirm CodeQL results in the Code Scanning page.
- [ ] Decide whether Trivy should block the CI pipeline after findings are reviewed.

## Part 3 – Concept Questions

### Q1. What is Software Supply Chain Security?

It means protecting the source code, dependencies, container images, and tools used to build and deliver software.

### Q2. Why do we use package-lock.json?

It records exact dependency versions and helps make installations consistent.

### Q3. What does npm audit check?

It checks npm dependencies for known security vulnerabilities.

### Q4. What does Dependabot do?

It checks supported dependencies for updates and can create update pull requests.

### Q5. What does CodeQL check?

It analyses source code for possible security weaknesses.

### Q6. What does Trivy scan?

It can scan filesystems, dependencies, container images, secrets, and supported configuration files.

### Q7. What is a CVE?

A CVE is a public identifier for a known security vulnerability.

### Q8. What does least privilege mean?

Give only the minimum permissions needed to complete a task.

### Q9. Why pin GitHub Actions to a SHA?

A full commit SHA identifies an exact revision of an action.

### Q10. Does a green pipeline prove that software is completely secure?

No. It only means the configured checks passed. Findings and application risks still need review.

## Part 4 – Practical Understanding

### Q11. What should you do when Trivy finds a Critical vulnerability?

Identify the affected component and version, check the CVE and fixed version, assess the impact, update or replace the component safely, then rebuild and rescan.

### Q12. Why should we not ignore every vulnerability?

A vulnerability may be exploitable and may affect the application. We should investigate it and document a valid reason before accepting any risk.

### Q13. What does `exit-code: '0'` mean in our current Trivy CI step?

It means the Trivy step does not fail the workflow because of matching findings. It reports findings but does not currently block the pipeline.

### Q14. What does `permissions: contents: read` do?

It gives the workflow read access to repository contents. Other permissions should be added only when required.

## Part 5 – Final Revision

Remember:

1. Check dependencies with npm audit.
2. Monitor dependency updates with Dependabot.
3. Analyse source code with CodeQL.
4. Scan project files and container images with Trivy.
5. Investigate and fix applicable vulnerabilities instead of hiding findings.

## Day 14 Status

Main practical work and GitHub Actions runs: completed as reported.

Trivy finding review and final Dependabot/Code Scanning settings verification: follow-up tasks remain.

Do not mark Day 14 fully verified until the follow-up checks above are completed.
