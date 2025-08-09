# Lambda Execution Role - DynamoDB Access
resource "aws_iam_role" "lambda_execution_role" {
  count = var.service_roles_config.create_lambda_role ? 1 : 0
  
  name = "${local.name_prefix}-Lambda-Execution-Role"
  path = var.service_roles_config.role_path
  description = "TechStart Solutions - Lambda Execution Role for serverless applications"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect = "Allow"
      Action = "sts:AssumeRole"
      Principal = {
        Service = "lambda.amazonaws.com"
      }
    }]
  })
  
  tags = merge(local.common_tags, {
    ServiceType = "Lambda"
    Purpose = "Serverless-DynamoDB-Access"
  })
}

resource "aws_iam_role_policy" "lambda_execution_policy" {
  count = var.service_roles_config.create_lambda_role ? 1 : 0
  
  name = "${local.name_prefix}-Lambda-Execution-Policy"
  role = aws_iam_role.lambda_execution_role[0].id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Action = var.dynamodb_configuration.allowed_actions
        Resource = "arn:aws:dynamodb:${local.region}:${local.account_id}:table/${var.dynamodb_configuration.table_name}"
      },
      {
        Effect = "Allow"
        Action = var.cloudwatch_configuration.allowed_actions
        Resource = [
          "arn:aws:logs:${local.region}:${local.account_id}:log-group:${var.cloudwatch_configuration.log_group_prefix}/lambda/*",
          "arn:aws:logs:${local.region}:${local.account_id}:log-group:${var.cloudwatch_configuration.log_group_prefix}/lambda/*:*"
        ]
      }
    ]
  })
}