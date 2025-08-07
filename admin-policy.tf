# TechStart Admin Policy - Executive Management Access
resource "aws_iam_policy" "admin_policy" {
  name        = "${local.name_prefix}-Admin-Policy"
  description = "TechStart Solutions - Executive admin access with controls"

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid      = "FullAdministrativeAccess"
        Effect   = "Allow"
        Action   = "*"
        Resource = "*"
      },
      {
        Sid    = "DenyBillingModification"
        Effect = "Deny"
        Action = [
          "aws-portal:ModifyBilling",
          "aws-portal:ModifyPaymentMethods",
          "budgets:ModifyBudget",
          "ce:CreateCostCategoryDefinition",
          "ce:DeleteCostCategoryDefinition"
        ]
        Resource = "*"
      },
      {
        Sid    = "DenyRootUserActions"
        Effect = "Deny"
        Action = [
          "iam:DeleteUser",
          "iam:DeleteRole"
        ]
        Resource = [
          "arn:aws:iam::*:user/root",
          "arn:aws:iam::*:role/OrganizationAccountAccessRole"
        ]
        Condition = {
          StringEquals = {
            "aws:userid" = "root"
          }
        }
      },
      {
        Sid    = "RequireMFAForCriticalActions"
        Effect = "Deny"
        Action = [
          "iam:DeleteUser",
          "iam:DeleteGroup",
          "iam:DeleteRole",
          "iam:DeletePolicy",
          "ec2:TerminateInstances"
        ]
        Resource = "*"
        Condition = {
          BoolIfExists = {
            "aws:MultiFactorAuthPresent" = "false"
          }
        }
      }
    ]
  })

  tags = local.common_tags
}