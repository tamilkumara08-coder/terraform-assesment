# Task 1 – Multi-Instance EC2 Provisioning

## Overview
This Terraform module provisions five AWS EC2 instances using a single input variable (`instances`) and the `for_each` meta-argument.

## Requirements
- Provision five EC2 instances.
- Configure a different instance type, root volume type, root volume size, and key pair for each instance.
- Use at least one `io1` or `io2` EBS volume.
- Apply `Name`, `Environment`, and `Owner` tags to every instance.
- Include a lifecycle block with `prevent_destroy = true`.
- Output a map containing each instance name, instance ID, and private IP address.

## Project Structure
```text
.
├── providers.tf
├── main.tf
├── variables.tf
├── terraform.tfvars
└── modules/
    └── ec2/
        ├── main.tf
        ├── variables.tf
        └── outputs.tf
```

## Configuration
- Cloud provider: AWS
- Region: ap-south-1 (Mumbai)
- Operating system: Ubuntu Server 24.04 LTS
- Instance resource: `aws_instance`
- Provisioning method: `for_each`

## Prerequisites
- Terraform installed.
- AWS CLI installed and configured.
- Valid Ubuntu AMI ID for the selected region.
- Five EC2 key pairs available in the selected region.
- Default VPC and subnet available, or suitable networking configured.

## Execution

Initialize Terraform:

```bash
terraform init
```

Format configuration:

```bash
terraform fmt -recursive
```

Validate configuration:

```bash
terraform validate
```

Review execution plan:

```bash
terraform plan
```

Apply configuration:

```bash
terraform apply
```

## Outputs
The root module displays a map containing:
- EC2 instance name
- EC2 instance ID
- EC2 private IP address

## Lifecycle
The `prevent_destroy = true` lifecycle rule protects the managed EC2 instances against Terraform destroy operations and replacement plans that require destruction.

## Task 2 — Remote State & Locking

### Objective

Configure Terraform remote state using an AWS S3 bucket and DynamoDB state locking to protect Terraform state during concurrent operations.

### Project Structure

```text
multi-instance-ec2/
├── README.md
├── backend.tf
├── main.tf
├── providers.tf
├── variables.tf
├── terraform.tfvars
├── modules/
│   └── ec2/
│       ├── main.tf
│       ├── variables.tf
│       └── outputs.tf
└── bootstrap/
    ├── main.tf
    └── providers.tf
```

### 1. Bootstrap Backend Infrastructure

Terraform requires the S3 bucket to exist before it can initialize an S3 backend.

Therefore, a separate bootstrap configuration is used to create the backend infrastructure.

**Resources created:**
- `aws_s3_bucket.terraform_state`
- `aws_dynamodb_table.terraform_state_lock`

Commands:

```bash
cd bootstrap
terraform init
terraform fmt
terraform validate
terraform plan
terraform apply
```

The bootstrap configuration uses local state because the remote backend does not exist yet.

### 2. Configure the S3 Backend


### 3. Migrate Local State to S3

From the root project directory:

```bash
cd ..
terraform init -migrate-state
```

This migrates the existing local Terraform state into the S3 backend.

Verify the state:

```bash
terraform state list
```
