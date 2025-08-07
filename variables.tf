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
