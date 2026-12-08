data "aws_iam_policy_document" "roleC_s3_permissions" {
  statement {
    effect = "Allow"

    actions = [
      "s3:*"
    ]

    resources = [
      aws_s3_bucket.roleC_bucket.arn,
      "${aws_s3_bucket.roleC_bucket.arn}/*"
    ]
  }
}

resource "aws_iam_role_policy" "roleC_s3_permissions" {
  name   = "roleC-single-bucket-access"
  role   = aws_iam_role.roleC.id
  policy = data.aws_iam_policy_document.roleC_s3_permissions.json
}
