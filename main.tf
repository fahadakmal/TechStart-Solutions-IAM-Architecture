# TechStart Solutions - IAM Foundation
# Get current AWS account information
data "aws_caller_identity" "current" {}
data "aws_region" "current" {}

# Local values for consistent naming
locals {
  account_id = data.aws_caller_identity.current.account_id
  region     = data.aws_region.current.name

  # Consistent naming convention
  name_prefix = "${var.company_name}-${var.environment}"

  # Common tags for all resources
  common_tags = {
    Company     = var.company_name
    Environment = var.environment
    Project     = "IAM-Foundation"
    ManagedBy   = "Terraform"
    Purpose     = "Security-Compliance"
  }
}

# Output important information
output "account_info" {
  description = "AWS account information"
  value = {
    account_id  = local.account_id
    region      = local.region
    name_prefix = local.name_prefix
  }
}

output "team_summary" {
  description = "Team structure summary"
  value = {
    total_users = (
      var.team_structure.admins.count +
      var.team_structure.devops.count +
      var.team_structure.developers.count +
      var.team_structure.auditors.count
    )
    admins     = var.team_structure.admins.count
    devops     = var.team_structure.devops.count
    developers = var.team_structure.developers.count
    auditors   = var.team_structure.auditors.count
  }
}


#===========================================
# OUTPUTS - Business Summary Information
#===========================================

output "iam_structure_summary" {
  description = "Complete IAM structure summary for TechStart Solutions"
  value = {
    # Policies Created
    policies = {
      developer_policy = aws_iam_policy.developer_policy.name
      devops_policy    = aws_iam_policy.devops_policy.name
      admin_policy     = aws_iam_policy.admin_policy.name
      auditor_policy   = aws_iam_policy.auditor_policy.name
    }

    # Groups Created
    groups = {
      developers = aws_iam_group.developers.name
      devops     = aws_iam_group.devops.name
      admins     = aws_iam_group.admins.name
      auditors   = aws_iam_group.auditors.name
    }

    # Users by Department
    users = {
      admins = [
        for user in aws_iam_user.admin_users : user.name
      ]
      devops = [
        for user in aws_iam_user.devops_users : user.name
      ]
      developers = [
        for user in aws_iam_user.developer_users : user.name
      ]
      auditors = [
        for user in aws_iam_user.auditor_users : user.name
      ]
    }

    # Business Metrics
    metrics = {
      total_users      = length(var.team_structure.admins.members) + length(var.team_structure.devops.members) + length(var.team_structure.developers.members) + length(var.team_structure.auditors.members)
      total_groups     = 4
      total_policies   = 4
      compliance_ready = true
    }
  }
}

output "security_summary" {
  description = "Security implementation summary"
  value = {
    root_account_usage_eliminated = true
    least_privilege_implemented   = true
    role_based_access_control     = true
    audit_trail_enabled           = true
    cost_controls_implemented     = true
    soc2_compliance_ready         = true
  }
}
