# roleA trust policy
data "aws_iam_policy_document" "roleA_trust" {
  statement {
    effect = "Allow"

    principals {
      type = "AWS"
      identifiers = [
        "arn:aws:iam::${var.account_a_id}:root"
      ]
    }

    actions = ["sts:AssumeRole"]
  }
}

resource "aws_iam_role" "roleA" {
  name               = "roleA"
  assume_role_policy = data.aws_iam_policy_document.roleA_trust.json
}


# roleB trust policy
data "aws_iam_policy_document" "roleB_trust" {
  statement {
    effect = "Allow"

    principals {
      type = "AWS"
      identifiers = [
        "arn:aws:iam::${var.account_a_id}:root"
      ]
    }

    actions = ["sts:AssumeRole"]
  }
}

resource "aws_iam_role" "roleB" {
  name               = "roleB"
  assume_role_policy = data.aws_iam_policy_document.roleB_trust.json
}
