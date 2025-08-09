# EC2 Instance Profile Role - CloudWatch Logging
resource "aws_iam_role" "ec2_instance_profile_role" {
  count = var.service_roles_config.create_ec2_role ? 1 : 0
  
  name = "${local.name_prefix}-EC2-Instance-Profile-Role"
  path = var.service_roles_config.role_path
  description = "TechStart Solutions - EC2 Instance Profile Role for virtual machines"
  
  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect = "Allow"
      Action = "sts:AssumeRole"
      Principal = {
        Service = "ec2.amazonaws.com"
      }
    }]
  })
  
  tags = merge(local.common_tags, {
    ServiceType = "EC2"
    Purpose = "Instance-CloudWatch-Logging"
  })
}

resource "aws_iam_role_policy" "ec2_instance_profile_policy" {
  count = var.service_roles_config.create_ec2_role ? 1 : 0
  
  name = "${local.name_prefix}-EC2-Instance-Profile-Policy"
  role = aws_iam_role.ec2_instance_profile_role[0].id
  
  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Action = var.cloudwatch_configuration.allowed_actions
        Resource = [
          "arn:aws:logs:${local.region}:${local.account_id}:log-group:${var.cloudwatch_configuration.log_group_prefix}/ec2/*",
          "arn:aws:logs:${local.region}:${local.account_id}:log-group:${var.cloudwatch_configuration.log_group_prefix}/ec2/*:*"
        ]
      }
    ]
  })
}

# EC2 Instance Profile (Required for EC2 to use IAM roles)
resource "aws_iam_instance_profile" "ec2_instance_profile" {
  count = var.service_roles_config.create_ec2_role ? 1 : 0
  
  name = "${local.name_prefix}-EC2-Instance-Profile"
  path = var.service_roles_config.role_path
  role = aws_iam_role.ec2_instance_profile_role[0].name
  
  tags = merge(local.common_tags, {
    ServiceType = "EC2"
    Purpose = "Instance-Profile-Wrapper"
  })
}