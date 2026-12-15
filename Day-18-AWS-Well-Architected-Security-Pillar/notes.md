# Day 18 - AWS Well-Architected Security Pillar

## 1. Introduction
The AWS Well-Architected Framework provides guidance for designing and operating secure, reliable, efficient and cost-effective workloads.

It contains six pillars:
1. Operational Excellence
2. Security
3. Reliability
4. Performance Efficiency
5. Cost Optimization
6. Sustainability

This optional study focuses on the Security Pillar.

## 2. Seven Security Design Principles

1. Strong Identity Foundation:
Use least privilege, appropriate authorization and temporary credentials.

2. Maintain Traceability:
Monitor, alert and audit actions and changes.

3. Apply Security at All Layers:
Protect accounts, networks, compute, operating systems, applications and code.

4. Automate Security Best Practices:
Use automation and Infrastructure as Code to apply consistent security controls.

5. Protect Data in Transit and at Rest:
Use encryption, tokenization and access controls where appropriate.

6. Keep People Away from Data:
Reduce unnecessary manual access to sensitive data.

7. Prepare for Security Events:
Maintain incident response processes and practise detection, investigation and recovery.

## 3. Identity and Access Management

Authentication verifies who an identity is.
Authorization determines what that identity can access.

Identity management covers:
- Human users.
- Applications and machines.
- Automated workloads.
- Temporary credentials.
- Centralized identity management.
- Secure storage and rotation of persistent secrets.
- Auditing identities and credentials.

## 4. IAM Best Practices
- Apply least privilege.
- Prefer IAM roles for workloads.
- Use temporary credentials.
- Enable MFA where appropriate.
- Avoid long-term static access keys.
- Review and remove unused identities.
- Audit permissions regularly.

## 5. Connection with Previous Tasks

Day 8 - IAM and OIDC:
GitHub Actions can use OIDC to obtain temporary AWS role credentials instead of storing long-term AWS access keys.

Day 13 - Secrets Management:
Secrets must not be committed to source code. Store necessary secrets securely, restrict access and rotate exposed credentials.

## 6. Two Design Principles - Self Check

Strong Identity Foundation:
Day 8 applies this through IAM roles, OIDC, least privilege and temporary credentials.

Protect Data in Transit and at Rest:
Day 13 supports this through secure secrets storage, encryption and controlled access to sensitive credentials.

## 7. DevSecOps Project Mapping
- Read-only GitHub Actions permissions: least privilege.
- SHA-pinned actions: supply-chain protection.
- Trivy: automated vulnerability scanning.
- Non-root Docker user: defense in depth.
- Git ignore rules: reduce accidental secret exposure.
- Monitoring and logs: traceability.

## 8. Practical Status
Reviewed existing project security configuration and mapped it to AWS Security Pillar principles.
No new AWS resources were created.

## 9. Important Note
This is a learning exercise, not an AWS architecture certification or a formal security audit.
