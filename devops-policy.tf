# TechStart DevOps Policy - Infrastructure Management
resource "aws_iam_policy" "devops_policy" {
  name        = "${local.name_prefix}-DevOps-Policy"
  description = "TechStart Solutions - DevOps infrastructure management"

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid    = "InfrastructureFullAccess"
        Effect = "Allow"
        Action = [
          "ec2:*",
          "vpc:*",
          "elasticloadbalancing:*",
          "autoscaling:*",
          "cloudformation:*",
          "route53:*"
        ]
        Resource = "*"
      },
      {
        Sid      = "S3FullAccess"
        Effect   = "Allow"
        Action   = ["s3:*"]
        Resource = "*"
      },
      {
        Sid    = "IAMReadOnlyForTroubleshooting"
        Effect = "Allow"
        Action = [
          "iam:Get*",
          "iam:List*",
          "iam:GenerateCredentialReport"
        ]
        Resource = "*"
      },
      {
        Sid    = "MonitoringAndLogging"
        Effect = "Allow"
        Action = [
          "cloudwatch:*",
          "logs:*",
          "cloudtrail:Get*",
          "cloudtrail:List*"
        ]
        Resource = "*"
      },
      {
        Sid    = "DenyUserManagement"
        Effect = "Deny"
        Action = [
          "iam:CreateUser",
          "iam:DeleteUser",
          "iam:AttachUserPolicy",
          "iam:DetachUserPolicy"
        ]
        Resource = "*"
      }
    ]
  })

  tags = local.common_tags
}