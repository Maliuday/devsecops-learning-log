# Day 15 – OWASP Top 10:2025 Self-Check

## A. Concept checklist

Mark a topic only after you can explain it in your own words.

- [ ] A01 – Broken Access Control
- [ ] A02 – Security Misconfiguration
- [ ] A03 – Software Supply Chain Failures
- [ ] A04 – Cryptographic Failures
- [ ] A05 – Injection
- [ ] A06 – Insecure Design
- [ ] A07 – Authentication Failures
- [ ] A08 – Software or Data Integrity Failures
- [ ] A09 – Security Logging & Alerting Failures
- [ ] A10 – Mishandling of Exceptional Conditions
- [ ] Authentication vs Authorization
- [ ] Least privilege
- [ ] Difference between logging and alerting

## B. Project review checklist

Based on the review performed during Day 15:

- [x] Reviewed the Dockerfile.
- [x] Confirmed the production image uses `USER node`.
- [x] Reviewed `.gitignore`.
- [x] Confirmed `.env` is not tracked by Git.
- [x] Confirmed `.env.example` is tracked as a template.
- [x] Added `trivy-fs-report.json` to `.gitignore`.
- [x] Added `trivy-image-report.json` to `.gitignore`.
- [x] Reviewed the CI workflow permissions.
- [x] Reviewed SHA-pinned actions in `ci.yml`.
- [x] Identified that Trivy `exit-code: '0'` is non-blocking.

## C. Still pending – do not mark complete yet

- [ ] Review actual Trivy filesystem findings.
- [ ] Review actual Trivy image findings.
- [ ] Decide which findings are applicable and prioritize them.
- [ ] Fix applicable findings or document a justified risk acceptance.
- [ ] Re-run scans after remediation.
- [ ] Verify the updated `.gitignore` change is committed and pushed in the final project repository.
- [ ] Complete the Day 15 quiz with at least 80%.
- [ ] Add this Day 15 documentation to the learning-log repository and push it.

## D. Knowledge test

Try answering without looking at the notes.

1. What does OWASP stand for?
2. What is the difference between authentication and authorization?
3. Give one example of Broken Access Control.
4. Why should debug mode be disabled in production?
5. What is a software supply chain?
6. How can parameterized queries reduce SQL injection risk?
7. Why is threat modelling useful?
8. What is the purpose of MFA?
9. Why should software artifacts and dependencies be verified?
10. What is the difference between logging and alerting?
11. Why should applications handle errors safely?
12. Does a green Trivy job with `exit-code: '0'` prove there are no vulnerabilities?

## E. Short answers for revision

1. OWASP Top 10 is an awareness document about important web application security risks.
2. Authentication verifies identity; authorization checks permissions.
3. Least privilege means giving only the permissions required.
4. Parameterized queries separate SQL code from user-supplied data.
5. Security logs support detection and incident investigation.
6. A scan identifies possible issues; the team must review and remediate them.
7. `exit-code: '0'` means Trivy findings do not fail this workflow step.

## Day 15 status

**Learning:** OWASP Top 10:2025 concepts and initial project configuration review covered.

**Not yet fully complete:** Actual Trivy findings review/remediation, quiz pass confirmation, and publishing the documentation to GitHub.
