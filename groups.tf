# Policy files are now included directly in this directory

#===========================================
# IAM GROUPS - Business Role Containers
#===========================================

# Developer Group - Application Development Team
resource "aws_iam_group" "developers" {
  name = "${local.name_prefix}-Developers"
  path = "/business-units/"
}

# DevOps Group - Infrastructure Management Team  
resource "aws_iam_group" "devops" {
  name = "${local.name_prefix}-DevOps"
  path = "/business-units/"
}

# Admin Group - Executive Management Team
resource "aws_iam_group" "admins" {
  name = "${local.name_prefix}-Admins"
  path = "/business-units/"
}

# Auditor Group - Compliance and Security Team
resource "aws_iam_group" "auditors" {
  name = "${local.name_prefix}-Auditors"
  path = "/business-units/"
}

#===========================================
# POLICY ATTACHMENTS - Connect Policies to Groups
#===========================================

# Attach Developer Policy to Developer Group
resource "aws_iam_group_policy_attachment" "developers_policy" {
  group      = aws_iam_group.developers.name
  policy_arn = aws_iam_policy.developer_policy.arn
}

# Attach DevOps Policy to DevOps Group
resource "aws_iam_group_policy_attachment" "devops_policy" {
  group      = aws_iam_group.devops.name
  policy_arn = aws_iam_policy.devops_policy.arn
}

# Attach Admin Policy to Admin Group
resource "aws_iam_group_policy_attachment" "admins_policy" {
  group      = aws_iam_group.admins.name
  policy_arn = aws_iam_policy.admin_policy.arn
}

# Attach Auditor Policy to Auditor Group
resource "aws_iam_group_policy_attachment" "auditors_policy" {
  group      = aws_iam_group.auditors.name
  policy_arn = aws_iam_policy.auditor_policy.arn
}

# Additional AWS Managed Policy for Auditors (SOC 2 Compliance)
resource "aws_iam_group_policy_attachment" "auditors_security_audit" {
  group      = aws_iam_group.auditors.name
  policy_arn = "arn:aws:iam::aws:policy/SecurityAudit"
}
