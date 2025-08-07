# TechStart Auditor Policy - SOC 2 Compliance Read-Only
resource "aws_iam_policy" "auditor_policy" {
  name        = "${local.name_prefix}-Auditor-Policy"
  description = "TechStart Solutions - SOC 2 compliance auditor access"

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid    = "ComplianceReadAccess"
        Effect = "Allow"
        Action = [
          "iam:Get*",
          "iam:List*",
          "iam:GenerateCredentialReport",
          "iam:GenerateServiceLastAccessedDetails",
          "ec2:Describe*",
          "s3:Get*",
          "s3:List*",
          "cloudtrail:Get*",
          "cloudtrail:List*",
          "cloudtrail:Describe*",
          "cloudwatch:Get*",
          "cloudwatch:List*",
          "cloudwatch:Describe*",
          "logs:Describe*",
          "logs:Get*",
          "logs:FilterLogEvents"
        ]
        Resource = "*"
      },
      {
        Sid    = "SecurityAuditTools"
        Effect = "Allow"
        Action = [
          "access-analyzer:Get*",
          "access-analyzer:List*",
          "config:Get*",
          "config:List*",
          "config:Describe*",
          "trustedadvisor:Describe*"
        ]
        Resource = "*"
      },
      {
        Sid    = "ComplianceReporting"
        Effect = "Allow"
        Action = [
          "organizations:List*",
          "organizations:Describe*",
          "account:Get*"
        ]
        Resource = "*"
      },
      {
        Sid    = "DenyAllModifications"
        Effect = "Deny"
        Action = [
          "iam:Create*",
          "iam:Delete*",
          "iam:Put*",
          "iam:Update*",
          "iam:Attach*",
          "iam:Detach*",
          "ec2:Create*",
          "ec2:Delete*",
          "ec2:Terminate*",
          "ec2:Stop*",
          "ec2:Modify*",
          "s3:Create*",
          "s3:Delete*",
          "s3:Put*",
          "cloudtrail:Create*",
          "cloudtrail:Delete*",
          "cloudtrail:Put*",
          "cloudtrail:Update*",
          "cloudwatch:Create*",
          "cloudwatch:Delete*",
          "cloudwatch:Put*",
          "logs:Create*",
          "logs:Delete*",
          "logs:Put*",
          "config:Put*",
          "config:Delete*",
          "organizations:Create*",
          "organizations:Delete*",
          "organizations:Update*"
        ]
        Resource = "*"
      }
    ]
  })

  tags = local.common_tags
}