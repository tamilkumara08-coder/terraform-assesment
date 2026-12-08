# Task 5 – Find and Fix the Bug


After reviewing the given code, I found an issue in the trust policy.

The original code uses the following principal ARN:

```hcl
identifiers = ["arn:aws:iam::000000000000:user/roleB"]
```

Here, `user/roleB` identifies an IAM user named `roleB`.

However, in Task 3, I created `roleB` as an IAM role, not an IAM user. Therefore, the principal ARN does not match the actual IAM identity.

## 2. Fixing the issue

I corrected the principal ARN by replacing `user/roleB` with `role/roleB`.


The corrected trust policy is:

```hcl
data "aws_iam_policy_document" "roleC_trust" {
  statement {
    effect = "Allow"

    principals {
      type = "AWS"

      identifiers = [
        "arn:aws:iam::${var.account_a_id}:role/roleB"
      ]
    }

    actions = ["sts:AssumeRole"]
  }
}

resource "aws_iam_role" "roleC" {
  name               = "roleC"
  assume_role_policy = data.aws_iam_policy_document.roleC_trust.json
}
```
