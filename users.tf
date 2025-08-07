# Admin Users - Executive Management
resource "aws_iam_user" "admin_users" {
  for_each = toset(var.team_structure.admins.members)

  name = each.value
  path = "/executives/"

  tags = merge(local.common_tags, {
    Department   = "Management"
    Role         = "Executive"
    BusinessUnit = "Leadership"
    UserType     = "Admin"
  })
}

# DevOps Users - Infrastructure Team
resource "aws_iam_user" "devops_users" {
  for_each = toset(var.team_structure.devops.members)

  name = each.value
  path = "/engineering/"

  tags = merge(local.common_tags, {
    Department   = "Engineering"
    Role         = "DevOps"
    BusinessUnit = "Infrastructure"
    UserType     = "DevOps"
  })
}

# Developer Users - Application Development Team
resource "aws_iam_user" "developer_users" {
  for_each = toset(var.team_structure.developers.members)

  name = each.value
  path = "/engineering/"

  tags = merge(local.common_tags, {
    Department   = "Engineering"
    Role         = "Developer"
    BusinessUnit = "Application-Development"
    UserType     = "Developer"
  })
}

# Auditor Users - Security and Compliance Team
resource "aws_iam_user" "auditor_users" {
  for_each = toset(var.team_structure.auditors.members)

  name = each.value
  path = "/security/"

  tags = merge(local.common_tags, {
    Department   = "Security"
    Role         = "Auditor"
    BusinessUnit = "Compliance"
    UserType     = "Auditor"
  })
}

#===========================================
# GROUP MEMBERSHIPS - Assign Users to Groups
#===========================================

# Add Admin Users to Admin Group
resource "aws_iam_group_membership" "admin_membership" {
  name = "${local.name_prefix}-admin-membership"

  users = [
    for user in aws_iam_user.admin_users : user.name
  ]

  group = aws_iam_group.admins.name
}

# Add DevOps Users to DevOps Group
resource "aws_iam_group_membership" "devops_membership" {
  name = "${local.name_prefix}-devops-membership"

  users = [
    for user in aws_iam_user.devops_users : user.name
  ]

  group = aws_iam_group.devops.name
}

# Add Developer Users to Developer Group
resource "aws_iam_group_membership" "developer_membership" {
  name = "${local.name_prefix}-developer-membership"

  users = [
    for user in aws_iam_user.developer_users : user.name
  ]

  group = aws_iam_group.developers.name
}

# Add Auditor Users to Auditor Group
resource "aws_iam_group_membership" "auditor_membership" {
  name = "${local.name_prefix}-auditor-membership"

  users = [
    for user in aws_iam_user.auditor_users : user.name
  ]

  group = aws_iam_group.auditors.name
}
