# Day 12 - Terraform Commands

## 1. Check Terraform Version

```bash
terraform version
```

## 2. Initialize Terraform

```bash
terraform init
```

## 3. Format Terraform Files

```bash
terraform fmt
```

## 4. Validate Configuration

```bash
terraform validate
```

## 5. Preview Infrastructure Changes

```bash
terraform plan
```

## 6. Apply Infrastructure Changes

```bash
terraform apply
```

## 7. Show Terraform State

```bash
terraform show
```

## 8. List Managed Resources

```bash
terraform state list
```

## 9. Destroy Managed Infrastructure

```bash
terraform destroy
```

## 10. Check Current Directory

```bash
pwd
```

## 11. List Files

```bash
ls -la
```

## Important Safety Notes

- Run Terraform commands inside the correct project directory.
- Review the plan before applying changes.
- `terraform apply` can create billable AWS resources.
- `terraform destroy` deletes resources managed by the configuration.
- Do not run apply or destroy against real AWS resources without checking billing and confirming the target environment.
- Never commit `terraform.tfstate`, state backups or credentials to Git.

## Status

- Commands documentation: Completed.
- Terraform hands-on practical: Completed.
