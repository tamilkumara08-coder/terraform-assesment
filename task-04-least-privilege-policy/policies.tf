locals {
  ecr_repository_arn = "arn:aws:ecr:ap-south-1:${var.account_a_id}:repository/${var.ecr_repository_name}"

  ecs_task_definition_arn = "arn:aws:ecs:ap-south-1:${var.account_a_id}:task-definition/${var.ecs_task_definition_family}:*"

  ecs_service_arn = "arn:aws:ecs:ap-south-1:${var.account_a_id}:service/${var.ecs_cluster_name}/${var.ecs_service_name}"

  build_artifact_bucket = "ci-build-artifacts-${var.account_a_id}"

  build_artifact_bucket_arn = "arn:aws:s3:::${local.build_artifact_bucket}"

  ecs_task_execution_role_arn = "arn:aws:iam::${var.account_a_id}:role/${var.ecs_task_execution_role_name}"

  ecs_task_role_arn = "arn:aws:iam::${var.account_a_id}:role/${var.ecs_task_role_name}"
}

data "aws_iam_user" "ci" {
  user_name = "ci"
}

data "aws_iam_policy_document" "ci_permissions" {

  # 1. Authenticate with Amazon ECR
  statement {
    sid    = "ECRAuthentication"
    effect = "Allow"

    actions = [
      "ecr:GetAuthorizationToken"
    ]

    resources = ["*"]
  }

  # 2. Push Docker images to one specific ECR repository
  statement {
    sid    = "ECRImagePush"
    effect = "Allow"

    actions = [
      "ecr:BatchCheckLayerAvailability",
      "ecr:InitiateLayerUpload",
      "ecr:UploadLayerPart",
      "ecr:CompleteLayerUpload",
      "ecr:PutImage"
    ]

    resources = [
      local.ecr_repository_arn
    ]
  }

  # 3. Register a new ECS task definition
  statement {
    sid    = "RegisterTaskDefinition"
    effect = "Allow"

    actions = [
      "ecs:RegisterTaskDefinition"
    ]

    resources = [
      local.ecs_task_definition_arn
    ]
  }

  # DescribeTaskDefinition does not support resource-level restriction
  statement {
    sid    = "DescribeTaskDefinition"
    effect = "Allow"

    actions = [
      "ecs:DescribeTaskDefinition"
    ]

    resources = ["*"]
  }

  # 4. Update only the specified ECS service
  statement {
    sid    = "DeployToSpecificECSService"
    effect = "Allow"

    actions = [
      "ecs:DescribeServices",
      "ecs:UpdateService"
    ]

    resources = [
      local.ecs_service_arn
    ]

    condition {
      test     = "ArnLike"
      variable = "ecs:task-definition"

      values = [
        local.ecs_task_definition_arn
      ]
    }
  }

  # 5. Allow ECS to use only the required task roles
  statement {
    sid    = "PassOnlyRequiredTaskRoles"
    effect = "Allow"

    actions = [
      "iam:PassRole"
    ]

    resources = [
      local.ecs_task_execution_role_arn,
      local.ecs_task_role_arn
    ]

    condition {
      test     = "StringEquals"
      variable = "iam:PassedToService"

      values = [
        "ecs-tasks.amazonaws.com"
      ]
    }
  }

  # 6. List the specific S3 build-artifact bucket
  statement {
    sid    = "ListBuildArtifactBucket"
    effect = "Allow"

    actions = [
      "s3:ListBucket"
    ]

    resources = [
      local.build_artifact_bucket_arn
    ]
  }

  # 7. Read objects from the specific S3 bucket
  statement {
    sid    = "ReadBuildArtifacts"
    effect = "Allow"

    actions = [
      "s3:GetObject"
    ]

    resources = [
      "${local.build_artifact_bucket_arn}/*"
    ]
  }
}

# Create the custom IAM policy
resource "aws_iam_policy" "ci_least_privilege" {
  name        = "ci-least-privilege-policy"
  description = "Least-privilege permissions for CI image push, ECS deployment and S3 artifact read"

  policy = data.aws_iam_policy_document.ci_permissions.json
}

# Attach the policy directly to the ci IAM user
resource "aws_iam_user_policy_attachment" "ci" {
  user       = data.aws_iam_user.ci.user_name
  policy_arn = aws_iam_policy.ci_least_privilege.arn
}
