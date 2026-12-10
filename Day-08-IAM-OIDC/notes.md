
# Day 8 - AWS IAM and OIDC

## 1. What is IAM?
IAM stands for Identity and Access Management.
It controls who can access AWS resources and what actions they can perform.

## 2. IAM Users
An IAM user represents a person or application that needs AWS access.

## 3. IAM Groups
IAM groups help manage permissions for multiple users together.

## 4. IAM Policies
Policies are JSON documents that define allowed or denied actions.

## 5. IAM Roles
IAM roles provide temporary permissions to trusted users or services.

## 6. Principle of Least Privilege
Give only the permissions required to perform a specific task.

## 7. What is OIDC?
OIDC stands for OpenID Connect.
It allows one service to verify the identity of another service.

## 8. GitHub Actions and AWS OIDC
GitHub Actions can use OIDC to request temporary AWS credentials.
This avoids storing long-term AWS access keys in GitHub secrets.

## 9. Security Best Practices
- Enable MFA.
- Avoid using the root account for daily tasks.
- Follow least privilege.
- Prefer IAM roles and temporary credentials.
- Never upload AWS keys or secrets to GitHub.

## Summary
I learned IAM users, groups, policies, roles,
least privilege and OIDC authentication.

