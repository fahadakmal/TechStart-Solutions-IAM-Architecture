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


# Password Policy Output for Documentation
output "password_policy_summary" {
  description = "TechStart password policy implementation summary"
  value = {
    minimum_length = var.password_policy.minimum_password_length
    complexity_requirements = {
      lowercase = var.password_policy.require_lowercase_characters
      uppercase = var.password_policy.require_uppercase_characters
      numbers   = var.password_policy.require_numbers
      symbols   = var.password_policy.require_symbols
    }
    rotation_policy = {
      max_age_days = var.password_policy.max_password_age
      history_count = var.password_policy.password_reuse_prevention
    }
    compliance_status = "SOC 2 Ready"
  }
}

# Security Implementation Summary
output "security_implementation_summary" {
  description = "Complete security implementation for TechStart Solutions"
  value = {
    password_policy = {
      implemented = true
      minimum_length = var.password_policy.minimum_password_length
      complexity_required = true
      rotation_days = var.password_policy.max_password_age
      compliance_status = "SOC 2 Compliant"
    }
    
    mfa_enforcement = {
      implemented = true
      required_for_all_users = true
      admin_enhanced_mfa = true
      emergency_procedures = true
      compliance_status = "SOC 2 Compliant"
    }
    
    policies_created = {
      mfa_enforcement = aws_iam_policy.mfa_enforcement_policy.name
      admin_enhanced_mfa = aws_iam_policy.admin_mfa_policy.name
      emergency_access = aws_iam_policy.emergency_access_policy.name
    }
    
    security_metrics = {
      authentication_factors = 2  # Password + MFA
      password_strength = "Enterprise Grade"
      account_takeover_risk = "Minimized"
      compliance_ready = true
    }
  }
}

#===========================================
# SERVICE ROLE OUTPUTS - Production Ready
#===========================================

output "service_roles_summary" {
  description = "Complete service roles implementation summary"
  value = {
    # ECS Task Role Information
    ecs_task_role = var.service_roles_config.create_ecs_role ? {
      role_name = aws_iam_role.ecs_task_role[0].name
      role_arn = aws_iam_role.ecs_task_role[0].arn
      s3_bucket_access = var.s3_configuration.bucket_name
      permissions = var.s3_configuration.allowed_actions
    } : null
    
    # Lambda Execution Role Information  
    lambda_execution_role = var.service_roles_config.create_lambda_role ? {
      role_name = aws_iam_role.lambda_execution_role[0].name
      role_arn = aws_iam_role.lambda_execution_role[0].arn
      dynamodb_table_access = var.dynamodb_configuration.table_name
      permissions = var.dynamodb_configuration.allowed_actions
    } : null
    
    # EC2 Instance Profile Information
    ec2_instance_profile = var.service_roles_config.create_ec2_role ? {
      role_name = aws_iam_role.ec2_instance_profile_role[0].name
      role_arn = aws_iam_role.ec2_instance_profile_role[0].arn
      instance_profile_name = aws_iam_instance_profile.ec2_instance_profile[0].name
      instance_profile_arn = aws_iam_instance_profile.ec2_instance_profile[0].arn
      cloudwatch_log_access = "${var.cloudwatch_configuration.log_group_prefix}/*"
    } : null

      resources_created = {
      s3_bucket = aws_s3_bucket.app_data_bucket.bucket
      dynamodb_table = aws_dynamodb_table.app_data_table.name
      ec2_instance = aws_instance.app_server.id
      kms_key = aws_kms_key.s3_encryption_key.key_id
    }
    
    # Configuration Summary
    configuration = {
      roles_created = {
        ecs_role = var.service_roles_config.create_ecs_role
        lambda_role = var.service_roles_config.create_lambda_role
        ec2_role = var.service_roles_config.create_ec2_role
      }
      security_principles = {
        least_privilege = true
        service_specific_access = true
        no_hardcoded_credentials = true
        resource_level_permissions = true
      }
    }
  }
}

# Individual role outputs for easy reference
output "ecs_task_role_arn" {
  description = "ECS Task Role ARN for task definitions"
  value = var.service_roles_config.create_ecs_role ? aws_iam_role.ecs_task_role[0].arn : null
}

output "lambda_execution_role_arn" {
  description = "Lambda Execution Role ARN for function configuration"
  value = var.service_roles_config.create_lambda_role ? aws_iam_role.lambda_execution_role[0].arn : null
}

output "ec2_instance_profile_name" {
  description = "EC2 Instance Profile name for EC2 launch configuration"
  value = var.service_roles_config.create_ec2_role ? aws_iam_instance_profile.ec2_instance_profile[0].name : null
}


# Add individual resource outputs for easy reference
output "s3_bucket_name" {
  description = "S3 bucket name for ECS task access"
  value = aws_s3_bucket.app_data_bucket.bucket
}

output "dynamodb_table_name" {
  description = "DynamoDB table name for Lambda access"
  value = aws_dynamodb_table.app_data_table.name
}

output "ec2_instance_id" {
  description = "EC2 instance ID for testing"
  value = aws_instance.app_server.id
}

output "ec2_public_ip" {
  description = "EC2 instance public IP for SSH access"
  value = aws_instance.app_server.public_ip
}