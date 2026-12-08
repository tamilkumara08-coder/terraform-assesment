# Task 4 — Least-Privilege IAM Policy

## Objective

Created a custom IAM policy for the existing `ci` user from Task 3.

The policy provides the permissions needed by the CI pipeline to:

1. Push Docker images to the `ci-app` ECR repository.
2. Register a new ECS task definition and update the `ci-app-service`.
3. Read build artifacts from the specified S3 bucket.

## Resources used

| Service | Resource name |
|---|---|
| ECR | `ci-app` |
| ECS cluster | `ci-cluster` |
| ECS service | `ci-app-service` |
| ECS task definition family | `ci-app` |
| S3 bucket | `ci-build-artifacts-<Account-A-ID>` |

## Permissions included

The policy includes the following permissions based on the pipeline requirements:

- ECR authentication and image upload.
- ECS task definition registration and description.
- ECS service description and update.
- `iam:PassRole` for the ECS task execution role and task role.
- S3 bucket listing and object reading.

## Permissions not included

I avoided granting broad permissions that are not required by this pipeline.

**ECR**
- No `ecr:*` access.
- Cannot create or delete repositories.
- Cannot delete images.
- Cannot push images to other repositories.

**ECS**
- No `ecs:*` access.
- Cannot create or delete clusters or services.
- Cannot update other ECS services.
- Cannot deregister task definitions.

**IAM**
- No `iam:*` access.
- Cannot create, modify or delete IAM users, roles or policies.
- `iam:PassRole` is limited to the two ECS roles and the ECS tasks service.

**S3**
- No `s3:*` access.
- Cannot upload, overwrite or delete objects.
- Cannot create or delete buckets.
- Cannot access other buckets.

## Resource-level permissions

Most permissions are restricted to the required resources.

A wildcard resource (`*`) is used for:

- `ecr:GetAuthorizationToken`
- `ecs:DescribeTaskDefinition`

These actions do not support resource-level restrictions, so the wildcard is required for these statements.

## Policy attachment

The policy is attached directly to the `ci` IAM user.

I chose direct attachment instead of attaching it to `group1`, because the `engine` user is also a member of that group. Attaching the policy to the group would give `engine` the same CI permissions.

## Assumptions

The assignment does not specify the actual AWS resource names, so I used the names listed above.

The ECR repository, ECS cluster, ECS service, task definition family, S3 bucket and referenced IAM roles are expected to exist before the pipeline uses these permissions.

This task covers IAM policy creation and attachment only. It does not create the application infrastructure.

## Production consideration

For a production GitHub Actions pipeline, I would prefer OIDC-based authentication with short-lived AWS credentials instead of storing long-lived IAM user access keys.
