# Day 12 - Infrastructure as Code with Terraform

## 1. What is Infrastructure as Code (IaC)?
Infrastructure as Code means managing and creating infrastructure using configuration files instead of manual steps.

## 2. What is Terraform?
Terraform is an Infrastructure as Code tool developed by HashiCorp. It helps create, update and manage infrastructure using configuration files.

## 3. What is a Terraform Provider?
A provider is a plugin that allows Terraform to interact with a cloud platform or service, such as AWS.

## 4. What is a Terraform Resource?
A resource represents an infrastructure component that Terraform manages, such as an AWS EC2 instance or S3 bucket.

## 5. What is a Terraform Configuration File?
Terraform configuration files use the `.tf` extension and are written in HashiCorp Configuration Language (HCL).

## 6. What is the Terraform Workflow?

1. Write configuration files.
2. Run `terraform init` to initialize the working directory.
3. Run `terraform fmt` to format configuration files.
4. Run `terraform validate` to check the configuration.
5. Run `terraform plan` to preview proposed changes.
6. Run `terraform apply` to apply the changes.

## 7. What is Terraform State?
Terraform state is a file that records the infrastructure resources managed by Terraform and their information.

The default local state file is named `terraform.tfstate`.

## 8. Why is Terraform State Important?
- It helps Terraform track managed resources.
- It maps configuration to real infrastructure.
- It helps Terraform determine which changes are required.

## 9. Why Should Terraform State Never Be Committed to Git?
- State files may contain sensitive information.
- Committing state can expose infrastructure details.
- Multiple team members may create conflicting state changes.
- It can cause security and management problems.

## 10. Where Should Terraform State Live in a Team?
Teams should use a secure remote backend with appropriate access control, encryption and state locking.

## 11. Important Terraform Files

- `main.tf` - Main infrastructure configuration.
- `variables.tf` - Input variable definitions.
- `outputs.tf` - Output values.
- `providers.tf` - Provider configuration.
- `terraform.tfstate` - Terraform state file.

## 12. Security Best Practices

- Never commit Terraform state files to Git.
- Never commit AWS credentials or secrets.
- Use least-privilege IAM permissions.
- Review `terraform plan` before applying changes.
- Use a secure remote backend for team projects.
- Protect state files with encryption and access controls.

## Summary

I learned the basics of Infrastructure as Code, Terraform, providers, resources, configuration files, the Terraform workflow and state management.

## Status

- Theory documentation: Completed.
- Self-check: Completed.
- Terraform hands-on practical: Completed.
