# TechStart Developer Policy - Limited Access for Application Development
resource "aws_iam_policy" "developer_policy" {
  name        = "${local.name_prefix}-Developer-Policy"
  description = "TechStart Solutions - Developer access with business constraints"

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid    = "DeveloperEC2Access"
        Effect = "Allow"
        Action = [
          "ec2:DescribeInstances",
          "ec2:DescribeImages",
          "ec2:DescribeKeyPairs",
          "ec2:DescribeSecurityGroups",
          "ec2:DescribeSubnets",
          "ec2:DescribeVpcs",
          "ec2:RunInstances",
          "ec2:TerminateInstances",
          "ec2:StopInstances",
          "ec2:StartInstances",
          "ec2:CreateTags"
        ]
        Resource = "*"
        Condition = {
          StringEquals = {
            "ec2:InstanceType" = var.developer_constraints.allowed_instance_types
          }
        }
      },
      {
        Sid    = "DeveloperS3Access"
        Effect = "Allow"
        Action = [
          "s3:GetObject",
          "s3:PutObject",
          "s3:DeleteObject",
          "s3:ListBucket"
        ]
        Resource = flatten([
          for prefix in var.developer_constraints.allowed_s3_prefixes : [
            "arn:aws:s3:::${prefix}",
            "arn:aws:s3:::${prefix}/*"
          ]
        ])
      },
      {
        Sid    = "ApplicationLogging"
        Effect = "Allow"
        Action = [
          "logs:CreateLogGroup",
          "logs:CreateLogStream",
          "logs:PutLogEvents",
          "logs:DescribeLogGroups"
        ]
        Resource = "arn:aws:logs:*:*:log-group:/techstart/*"
      },
      {
        Sid    = "DenyProductionAccess"
        Effect = "Deny"
        Action = "*"
        Resource = flatten([
          for prefix in var.developer_constraints.denied_s3_prefixes : [
            "arn:aws:s3:::${prefix}",
            "arn:aws:s3:::${prefix}/*"
          ]
        ])
      }
    ]
  })

  tags = local.common_tags
}