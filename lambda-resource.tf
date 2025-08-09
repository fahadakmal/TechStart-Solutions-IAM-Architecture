resource "aws_dynamodb_table" "app_data_table" {
  name           = "${local.name_prefix}-${var.dynamodb_configuration.table_name}"
  billing_mode   = "PAY_PER_REQUEST"
  hash_key       = "id"
  
  attribute {
    name = "id"
    type = "S"
  }
  
  tags = merge(local.common_tags, {
    ServiceType = "DynamoDB"
    Purpose     = "Application-Data-Storage"
  })
}