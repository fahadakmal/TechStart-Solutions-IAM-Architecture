# TechStart Solutions - Business Variables
variable "company_name" {
  description = "Company name for resource naming"
  type        = string
  default     = "TechStart-Solutions"
}

variable "aws_region" {
  description = "AWS region for resources"
  type        = string
  default     = "us-east-1"
}

variable "environment" {
  description = "Environment (production for this implementation)"
  type        = string
  default     = "production"
}

# Business Team Structure
variable "team_structure" {
  description = "TechStart team organization"
  type = object({
    admins = object({
      count   = number
      members = list(string)
    })
    devops = object({
      count   = number
      members = list(string)
    })
    developers = object({
      count   = number
      members = list(string)
    })
    auditors = object({
      count   = number
      members = list(string)
    })
  })

  default = {
    admins = {
      count   = 2
      members = ["sarah.chen.cto", "mike.rodriguez.vp"]
    }
    devops = {
      count   = 3
      members = ["alex.kim.devops", "jordan.smith.devops", "taylor.brown.devops"]
    }
    developers = {
      count = 8
      members = [
        "emma.wilson.dev", "david.lee.dev", "lisa.garcia.dev", "ryan.johnson.dev",
        "priya.patel.dev", "carlos.martinez.dev", "amy.zhang.dev", "james.taylor.dev"
      ]
    }
    auditors = {
      count   = 2
      members = ["rachel.adams.security", "kevin.wong.security"]
    }
  }
}

# Business Constraints
variable "developer_constraints" {
  description = "Business constraints for developers"
  type = object({
    allowed_instance_types = list(string)
    allowed_s3_prefixes    = list(string)
    denied_s3_prefixes     = list(string)
  })

  default = {
    allowed_instance_types = ["t2.micro", "t2.small", "t3.micro", "t3.small"]
    allowed_s3_prefixes    = ["techstart-dev-*", "techstart-staging-*"]
    denied_s3_prefixes     = ["techstart-prod-*"]
  }
}

# Compliance Requirements
variable "compliance_settings" {
  description = "SOC 2 compliance requirements"
  type = object({
    require_mfa_for_admins   = bool
    audit_log_retention_days = number
    deny_root_user_actions   = bool
  })

  default = {
    require_mfa_for_admins   = true
    audit_log_retention_days = 90
    deny_root_user_actions   = true
  }
}

# Password Policy Configuration
variable "password_policy" {
  description = "TechStart enterprise password policy requirements"
  type = object({
    minimum_password_length        = number
    require_lowercase_characters   = bool
    require_uppercase_characters   = bool
    require_numbers               = bool
    require_symbols               = bool
    allow_users_to_change_password = bool
    max_password_age              = number
    password_reuse_prevention     = number
    hard_expiry                   = bool
  })
  
  default = {
    minimum_password_length        = 14  # Enterprise standard
    require_lowercase_characters   = true
    require_uppercase_characters   = true
    require_numbers               = true
    require_symbols               = true
    allow_users_to_change_password = true
    max_password_age              = 90   # 90 days for compliance
    password_reuse_prevention     = 5    # Can't reuse last 5 passwords
    hard_expiry                   = false # Allow grace period
  }
}

# MFA Policy Configuration
variable "mfa_policy" {
  description = "Multi-factor authentication requirements"
  type = object({
    require_mfa_for_console_access    = bool
    require_mfa_for_api_access        = bool
    mfa_age_restriction_days          = number
    allow_mfa_device_management       = bool
  })
  
  default = {
    require_mfa_for_console_access = true
    require_mfa_for_api_access     = true  # For sensitive operations
    mfa_age_restriction_days       = 1     # MFA must be used within 24 hours
    allow_mfa_device_management    = true  # Users can manage their own MFA
  }
}