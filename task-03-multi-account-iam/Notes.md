# Task 3 — Multi-Account IAM & Cross-Account Access

## 1. Would you give engine and ci IAM users with access keys in production?

I would not issue permanent IAM user access keys to human engineers or CI/CD pipelines. For human access, I would use AWS IAM Identity Center integrated with our corporate identity provider, assigning permission sets to users and groups. Engineers can authenticate through AWS CLI SSO, and Terraform's AWS provider can consume the same SSO profiles natively. 
Example ~/.aws/config:


For ci pipeline I would configure an AWS OIDC provider and a restricted IAM role. GitHub would exchange its OIDC token for temporary STS credentials. This eliminates long-lived access keys and improves credential security.

## 2. Why trust roleB's specific ARN instead of Account A root in roleC's trust policy?

I would trust only `roleB` instead of the entire Account A because I want to control exactly who can access `roleC`.

If I trust Account A's root, other users or roles in that account could also be allowed to assume `roleC` if they are granted the required permissions.

But if I trust only `roleB`, only that specific role can access `roleC`. This gives better control and avoids unnecessary access.

In simple terms, I don't want to trust the whole account when I only need one particular role to access my resource.
