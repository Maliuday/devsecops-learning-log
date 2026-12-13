# Day 12 - Terraform Self Check

## Main Question

What is Terraform state, why must it never be committed to Git, and where should it live in a team?

## Answer

Terraform state is a file that stores information about the infrastructure managed by Terraform.

It should never be committed to Git because it may contain sensitive information and infrastructure details.

In a team, Terraform state should be stored in a secure remote backend with encryption, access control and state locking.

## Additional Questions

### 1. What is Terraform?
Terraform is an Infrastructure as Code tool used to create and manage infrastructure.

### 2. What is IaC?
IaC means managing infrastructure through configuration files.

### 3. What is a Terraform Provider?
A provider allows Terraform to interact with cloud platforms and services.

### 4. What is a Terraform Resource?
A resource represents an infrastructure component managed by Terraform.

### 5. What does terraform init do?
It initializes the Terraform working directory and downloads required providers.

### 6. What does terraform plan do?
It previews the infrastructure changes Terraform intends to make.

### 7. What does terraform apply do?
It applies the planned changes to the infrastructure.

### 8. What does terraform destroy do?
It destroys infrastructure managed by the Terraform configuration.

## Status

- Theory: Completed.
- Notes: Completed.
- Commands documentation: Completed.
- Self-check: Completed.
- Terraform hands-on practical: Completed.
