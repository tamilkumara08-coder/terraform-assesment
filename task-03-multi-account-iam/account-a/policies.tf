data "aws_iam_policy_document" "roleA_permissions" {
  statement {
    effect = "Allow"

    not_actions = [
      "iam:*"
    ]

    resources = ["*"]
  }
}

resource "aws_iam_role_policy" "roleA_permissions" {
  name   = "roleA-admin-except-iam"
  role   = aws_iam_role.roleA.id
  policy = data.aws_iam_policy_document.roleA_permissions.json
}


data "aws_iam_policy_document" "roleB_permissions" {
  statement {
    effect = "Allow"

    actions = [
      "sts:AssumeRole"
    ]

    resources = [
      "arn:aws:iam::${var.account_b_id}:role/roleC"
    ]
  }
}

resource "aws_iam_role_policy" "roleB_permissions" {
  name   = "roleB-assume-roleC"
  role   = aws_iam_role.roleB.id
  policy = data.aws_iam_policy_document.roleB_permissions.json
}
