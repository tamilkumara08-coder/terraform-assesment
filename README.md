# Terraform AWS Assessment – Tasks 1 to 5

This repository contains my solutions for five Terraform and AWS assessment tasks. The work covers EC2 provisioning, remote state management, multi-account IAM configuration, least-privilege access policies, and IAM troubleshooting.

## Tasks Overview

### Task 1 – EC2 Instance Provisioning

Created an EC2 configuration using a reusable Terraform module.

The implementation separates the root configuration from the EC2 module to keep the code organized and reusable.

**Key concepts:**
- Terraform modules
- Input variables and outputs
- AWS provider configuration
- Resource provisioning

**Folder:** `task-01-02-ec2-remote-state/`

### Task 2 – Remote State and State Locking

Extended the Terraform configuration to use an S3 backend for remote state storage and DynamoDB for state locking.

The backend infrastructure is created separately using a bootstrap configuration before configuring the main Terraform project to use the remote backend.

**Key concepts:**
- S3 remote backend
- DynamoDB state locking
- Backend bootstrap configuration
- Terraform state migration
- Team collaboration and state consistency

**Folder:** `task-01-02-ec2-remote-state/`

### Task 3 – Multi-Account IAM Configuration

Implemented IAM users, groups, roles, and policies across two AWS accounts.

In Account A, created IAM users and groups, along with `roleA` and `roleB`.

In Account B, created `roleC` and configured it to trust the specific `roleB` ARN from Account A. Also configured access to a designated S3 bucket.

**Key concepts:**
- IAM users and groups
- Identity-based policies
- Trust policies
- IAM roles
- Cross-account role assumption
- STS AssumeRole
- S3 access permissions

**Folder:** `task-03-multi-account-iam/`

### Task 4 – Least-Privilege IAM Policy for CI

Created a custom IAM policy for the `ci` user with permissions required by a CI/CD pipeline.

The policy covers pushing Docker images to a specific ECR repository, registering ECS task definition revisions, updating a specific ECS service, and reading build artifacts from a designated S3 bucket.

The permissions are restricted to the required resources wherever supported. The policy also uses `iam:PassRole` with a condition limiting role passing to ECS tasks.

Documented the permissions deliberately excluded and the reasons for excluding them.

**Key concepts:**
- IAM least privilege
- Amazon ECR
- Amazon ECS
- ECS task definitions and services
- IAM PassRole
- S3 read permissions
- Custom IAM policy documents

**Folder:** `task-04-least-privilege-policy/`

### Task 5 – Find and Fix the Bug

Reviewed a Terraform configuration intended to allow an IAM role in Account A to assume a role in Account B.

Identified an incorrect principal ARN in the trust policy. The configuration referred to `user/roleB`, whereas `roleB` was created as an IAM role.

Corrected the ARN to use `role/roleB` and documented the issue and the correction.

**Key concepts:**
- IAM ARN structure
- Trust policy validation
- IAM principal identification
- Cross-account role assumption
- Terraform troubleshooting

**Folder:** `task-05-find-and-fix-the-bug/`

## Technologies Used

- AWS
- Terraform
- AWS IAM
- Amazon EC2
- Amazon S3
- Amazon DynamoDB
- AWS STS
- Amazon ECR
- Amazon ECS

## Terraform Workflow

The following commands were used to format, initialize, validate, and review Terraform configurations:

```bash
terraform fmt
terraform init
terraform validate
terraform plan
terraform apply
```

For the remote-state migration, Terraform was initialized using:

```bash
terraform init -migrate-state
```

## Repository Structure

```text
terraform-assessment/
│
├── README.md
│
├── task-01-02-ec2-remote-state/
│
├── task-03-multi-account-iam/
│
├── task-04-least-privilege-policy/
│
└── task-05-find-and-fix-the-bug/
```

## Security Considerations

- AWS credentials and secret access keys are not committed to the repository.
- Terraform state files and local `.terraform` directories are excluded through `.gitignore`.
- Provider lock files are retained for consistent provider installation.
- IAM policies are scoped to the required resources wherever possible.
- Cross-account access is restricted to the intended IAM role.
