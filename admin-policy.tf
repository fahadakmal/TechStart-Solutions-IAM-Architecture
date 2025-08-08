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

# Enhanced MFA Policy for Administrators - Extra Security
resource "aws_iam_policy" "admin_mfa_policy" {
  name        = "${local.name_prefix}-Admin-MFA-Enhanced"
  description = "TechStart Solutions - Enhanced MFA requirements for administrators"
  
  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid    = "RequireMFAForCriticalActions"
        Effect = "Deny"
        Action = [
          "iam:DeleteUser",
          "iam:DeleteGroup",
          "iam:DeleteRole",
          "iam:DeletePolicy",
          "iam:AttachUserPolicy",
          "iam:DetachUserPolicy",
          "iam:AttachGroupPolicy",
          "iam:DetachGroupPolicy",
          "iam:CreateUser",
          "iam:CreateGroup",
          "iam:CreateRole",
          "ec2:TerminateInstances",
          "rds:DeleteDBInstance",
          "s3:DeleteBucket"
        ]
        Resource = "*"
        Condition = {
          BoolIfExists = {
            "aws:MultiFactorAuthPresent" = "false"
          }
        }
      },
      {
        Sid    = "RequireRecentMFA"
        Effect = "Deny"
        Action = [
          "iam:DeleteUser",
          "iam:DeleteGroup", 
          "iam:DeleteRole",
          "iam:DeletePolicy"
        ]
        Resource = "*"
        Condition = {
          NumericGreaterThan = {
            "aws:MultiFactorAuthAge" = "3600"  # MFA must be within 1 hour
          }
        }
      }
    ]
  })
  
  tags = merge(local.common_tags, {
    SecurityLevel = "Maximum"
    PolicyType    = "Admin-MFA-Enhanced"
    Compliance    = "SOC2-Critical"
  })
}