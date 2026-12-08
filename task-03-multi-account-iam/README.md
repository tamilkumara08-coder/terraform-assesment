# Task 3 – Multi-Account IAM and Cross-Account Access

## Overview

This task is about setting up IAM users, groups and roles across two AWS accounts and allowing controlled access between them.

I have used Terraform to create the IAM resources and configure the cross-account role access.

## AWS Account Setup

| Account | Account ID | Resources |
|---|---|---|
| Account A | `000000000000` | IAM users, groups, roleA and roleB |
| Account B | `111111111111` | S3 bucket and roleC |

Replace these example account IDs with the actual AWS account IDs before deployment.

## What I Have Created

### Account A

**IAM users**

- `engine`
- `ci`
- `developer1`
- `developer2`

**IAM groups**

| Group | Members | Access requirement |
|---|---|---|
| group1 | engine, ci | CLI/programmatic access only |
| group2 | developer1, developer2 | Console and CLI access |

The users and group memberships are created through Terraform. Login passwords and access keys are created separately through AWS IAM Console.

**IAM roles**

- `roleA` – Administrative access to AWS services except IAM.
- `roleB` – Has permission to assume `roleC` in Account B.

### Account B

**S3 bucket**

A dedicated S3 bucket is created for this task.

**IAM role**

- `roleC` – Allows access to the designated S3 bucket and its objects.
- Its trust policy allows only `roleB` from Account A to assume it.

## Cross-Account Access Flow

The intended access flow is:

```text
Account A
   |
   | roleB
   |
   | sts:AssumeRole
   v
Account B
   |
   | roleC
   |
   v
Specific S3 Bucket
```

Two things are required for cross-account role assumption:

1. `roleB` must have an identity-based policy allowing `sts:AssumeRole` on `roleC`.
2. `roleC` must trust the specific ARN of `roleB` in its trust policy.

This prevents other identities in Account A from directly assuming `roleC`.

## Repository Structure

```text
task-03-multi-account-iam/
│
├── README.md
├── NOTES.md
│
├── account-a/
│   ├── providers.tf
│   ├── users.tf
│   ├── groups.tf
│   ├── roles.tf
│   ├── policies.tf
│   ├── variables.tf
│   └── terraform.tfvars
│
└── account-b/
    ├── providers.tf
    ├── main.tf
    ├── roles.tf
    ├── policies.tf
    ├── variables.tf
    └── terraform.tfvars
```

## AWS Authentication for Terraform

I use separate AWS CLI profiles to authenticate Terraform against the two accounts.

Configure the profiles:

```bash
aws configure --profile account-a
aws configure --profile account-b
```

The credentials must belong to authorized provisioning identities with sufficient permissions to create the resources in each account.

Account A provider:

```hcl
provider "aws" {
  region  = "ap-south-1"
  profile = "account-a"
}
```

Account B provider:

```hcl
provider "aws" {
  region  = "ap-south-1"
  profile = "account-b"
}
```

These profiles are used by Terraform to provision the infrastructure. They are separate from the IAM users created as part of this assignment.

## Deploying the Configuration

Run the following commands separately in each account directory.

### Account A

```bash
cd account-a

terraform init
terraform validate
terraform plan
terraform apply
```

### Account B

```bash
cd account-b

terraform init
terraform validate
terraform plan
terraform apply
```

Make sure the account IDs in `terraform.tfvars` are correct before applying.

## CI/CD Authentication

For the assessment implementation, GitHub Actions can authenticate using the `ci` IAM user's access key and secret key stored in GitHub Repository Secrets.

The following secrets are used:

- `AWS_ACCESS_KEY_ID`
- `AWS_SECRET_ACCESS_KEY`

For production, I would prefer GitHub OIDC with an IAM role instead of storing permanent AWS access keys in GitHub.

## Security Considerations

- I have kept user credentials separate from the Terraform user and group configuration.
- Access keys and console passwords are not created or stored through Terraform.
- Terraform state files can contain sensitive infrastructure information and must not be committed to Git.
- In production, I would use IAM Identity Center for human access and OIDC for GitHub Actions.

