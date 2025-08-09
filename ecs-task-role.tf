
# ECS Task Role - Web Application S3 Access
resource "aws_iam_role" "ecs_task_role" {
  count = var.service_roles_config.create_ecs_role ? 1 : 0
  
  name = "${local.name_prefix}-ECS-Task-Role"
  path = var.service_roles_config.role_path
  description = "TechStart Solutions - ECS Task Role for containerized applications"
  
  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect = "Allow"
      Action = "sts:AssumeRole"
      Principal = {
        Service = "ecs-tasks.amazonaws.com"
      }
    }]
  })
  
  tags = merge(local.common_tags, {
    ServiceType = "ECS"
    Purpose = "Application-S3-Access"
  })
}

resource "aws_iam_role_policy" "ecs_task_policy" {
  count = var.service_roles_config.create_ecs_role ? 1 : 0
  
  name = "${local.name_prefix}-ECS-Task-Policy"
  role = aws_iam_role.ecs_task_role[0].id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Action = var.s3_configuration.allowed_actions
        Resource = [
          "arn:aws:s3:::${local.name_prefix}-${var.s3_configuration.bucket_name}",
          "arn:aws:s3:::${local.name_prefix}-${var.s3_configuration.bucket_name}/*"
        ]
      }
    ]
  })
}
