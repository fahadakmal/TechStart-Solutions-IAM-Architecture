
# Emergency Access Policy - Break-glass procedure with extra logging
resource "aws_iam_policy" "emergency_access_policy" {
  name        = "${local.name_prefix}-Emergency-Access"
  description = "TechStart Solutions - Emergency access with enhanced audit trail"
  
  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid    = "EmergencyFullAccess"
        Effect = "Allow"
        Action = "*"
        Resource = "*"
        Condition = {
          StringEquals = {
            "aws:RequestTag/EmergencyAccess" = "true"
          }
        }
      },
      {
        Sid    = "RequireEmergencyTagging"
        Effect = "Deny"
        Action = [
          "iam:*",
          "ec2:TerminateInstances",
          "rds:DeleteDBInstance",
          "s3:DeleteBucket"
        ]
        Resource = "*"
        Condition = {
          StringNotEquals = {
            "aws:RequestTag/EmergencyAccess" = "true"
          }
        }
      }
    ]
  })
  
  tags = merge(local.common_tags, {
    SecurityLevel = "Emergency"
    PolicyType    = "Break-Glass"
    AuditRequired = "true"
  })
}
