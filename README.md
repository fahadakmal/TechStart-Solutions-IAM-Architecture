# 🏢 TechStart Solutions - IAM Foundation Project

**Enterprise-Grade Identity and Access Management Implementation**

[![Terraform](https://img.shields.io/badge/Terraform-1.5+-purple.svg)](https://terraform.io)
[![AWS](https://img.shields.io/badge/AWS-IAM-orange.svg)](https://aws.amazon.com/iam/)
[![License](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)

## 📋 Project Overview

This project transforms TechStart Solutions from a **security risk** (shared root account) to **enterprise-ready** with proper Identity and Access Management (IAM) infrastructure.

### 🎯 Business Problem Solved
- **Before:** 25 employees sharing AWS root account credentials
- **After:** Role-based access control with least privilege principles
- **Impact:** SOC 2 compliance ready, security risks eliminated, cost controls implemented

## 🏗️ Architecture

TechStart Solutions IAM Architecture
├── Management Layer (2 users)
│ ├── sarah.chen.cto → TechStart-Admins → Full Access (restricted)
│ └── mike.rodriguez.vp → TechStart-Admins → Full Access (restricted)
├── Infrastructure Layer (3 users)
│ ├── alex.kim.devops → TechStart-DevOps → Infrastructure Management
│ ├── jordan.smith.devops → TechStart-DevOps → Infrastructure Management
│ └── taylor.brown.devops → TechStart-DevOps → Infrastructure Management
├── Development Layer (8 users)
│ ├── emma.wilson.dev → TechStart-Developers → Limited EC2 + S3
│ ├── david.lee.dev → TechStart-Developers → Limited EC2 + S3
│ ├── lisa.garcia.dev → TechStart-Developers → Limited EC2 + S3
│ ├── ryan.johnson.dev → TechStart-Developers → Limited EC2 + S3
│ ├── priya.patel.dev → TechStart-Developers → Limited EC2 + S3
│ ├── carlos.martinez.dev → TechStart-Developers → Limited EC2 + S3
│ ├── amy.zhang.dev → TechStart-Developers → Limited EC2 + S3
│ └── james.taylor.dev → TechStart-Developers → Limited EC2 + S3
└── Security Layer (2 users)
├── rachel.adams.security → TechStart-Auditors → Read-Only Access
└── kevin.wong.security → TechStart-Auditors → Read-Only Access


## 🎯 Key Features

### ✅ Security Controls
- **Least Privilege Access** - Users get minimum required permissions
- **Role-Based Access Control** - Permissions based on job function
- **Cost Controls** - Developers limited to small instance types
- **Production Protection** - Explicit deny for production resources
- **MFA Requirements** - Multi-factor authentication for critical actions

### ✅ Compliance Ready
- **SOC 2 Compliance** - Audit trail and access controls
- **Separation of Duties** - Clear role boundaries
- **Administrative Controls** - Management oversight capabilities
- **Audit Capabilities** - Complete activity logging

### ✅ Operational Excellence
- **Infrastructure as Code** - Everything managed through Terraform
- **Scalable Design** - Easy to add new team members
- **Consistent Permissions** - No manual configuration errors
- **Version Controlled** - All changes tracked in Git

## 🚀 Quick Start

### Prerequisites
- AWS CLI configured with appropriate permissions
- Terraform 1.5+ installed
- Git for version control

### Deployment
```bash
# Clone the repository
git clone <your-repo-url>
cd techstart-iam-foundation

# Initialize Terraform
cd terraform
terraform init

# Review the deployment plan
terraform plan

# Deploy the infrastructure
terraform apply
```

### Deployment Verification
After successful deployment, you can verify the infrastructure in the AWS Console:

![Terraform Output](screenshots/terraform-output.png)
*Terraform deployment output showing all created resources*

### Cleanup
```bash
# Remove all resources
terraform destroy
```

## 📊 Resources Created

| Resource Type | Count | Purpose |
|---------------|-------|---------|
| IAM Policies | 4 | Define permissions for each role |
| IAM Groups | 4 | Organize users by business function |
| IAM Users | 15 | Individual employee access |
| Group Memberships | 4 | Connect users to appropriate groups |
| Policy Attachments | 5 | Connect policies to groups |

### AWS Console Verification

#### IAM Groups Created
![AWS Console Groups](screenshots/aws-console-groups.png)
*IAM Groups in AWS Console showing the four business-aligned groups*

#### IAM Users Created
![AWS Console Users](screenshots/aws-console-users.png)
*IAM Users in AWS Console organized by department paths*

#### Policy Implementation Details
![Policy Details](screenshots/policy-details.png)
*Detailed view of IAM policies showing permissions and restrictions*

## 🔐 Security Implementation

### Admin Policy Restrictions
```json
{
  "Sid": "DenyBillingModification",
  "Effect": "Deny",
  "Action": [
    "aws-portal:ModifyBilling",
    "budgets:ModifyBudget"
  ]
}
```

### Developer Cost Controls
```json
{
  "Condition": {
    "StringEquals": {
      "ec2:InstanceType": ["t2.micro", "t2.small", "t3.micro", "t3.small"]
    }
  }
}
```

### Production Protection
```json
{
  "Sid": "DenyProductionAccess",
  "Effect": "Deny",
  "Action": "*",
  "Resource": ["arn:aws:s3:::techstart-prod-*"]
}
```

## 📈 Business Impact

### Security Improvements
- ✅ 100% elimination of root account sharing
- ✅ Least privilege access for all users
- ✅ Complete audit trail of all actions
- ✅ Resource-level permissions preventing accidents

### Compliance Benefits
- ✅ SOC 2 readiness with proper access controls
- ✅ Audit trail for all administrative actions
- ✅ Role segregation meeting compliance requirements
- ✅ Access review capabilities for periodic audits

### Cost Control
- ✅ Instance type restrictions (t2/t3 only for developers)
- ✅ S3 bucket naming conventions preventing sprawl
- ✅ Resource tagging for cost allocation
- ✅ Permission boundaries preventing over-provisioning

## 🧪 Testing & Validation

### Automated Tests
```bash
# Validate Terraform configuration
terraform validate

# Check policy syntax
terraform plan

# Verify resource creation
terraform output
```

### Manual Verification
```bash
# List created groups
aws iam list-groups --query 'Groups[?contains(GroupName, `TechStart`)].GroupName'

# List created users
aws iam list-users --query 'Users[?contains(Path, `/`)].UserName'

# Check user group membership
aws iam get-groups-for-user --user-name emma.wilson.dev
```

### CLI Verification Results
![CLI Verification](screenshots/cli-verification.png)
*Command-line verification of IAM resources and group memberships*

## 📁 Project Structure
```
techstart-iam-foundation/
├── terraform/
│   ├── main.tf              # Main Terraform configuration
│   ├── variables.tf         # Business requirements and constraints
│   ├── providers.tf         # AWS provider configuration
│   └── outputs.tf           # Output definitions
├── docs/
│   ├── architecture.md      # Detailed architecture documentation
│   ├── security-analysis.md # Security implementation details
│   └── compliance-report.md # SOC 2 compliance mapping
├── screenshots/
│   ├── terraform-apply.png  # Successful deployment
│   ├── aws-console-groups.png # IAM groups in console
│   ├── aws-console-users.png  # IAM users in console
│   └── policy-details.png     # Policy configuration
└── README.md               # This file
```

## 🎓 Skills Demonstrated

### Technical Skills
- **Infrastructure as Code** - Terraform expertise
- **AWS IAM** - Advanced identity and access management
- **Security Architecture** - Least privilege and defense in depth
- **Policy Language** - JSON policy creation with conditions
- **Automation** - Scalable, repeatable deployments

### Business Skills
- **Requirements Analysis** - Translated business needs to technical solutions
- **Compliance Understanding** - SOC 2 and security frameworks
- **Risk Assessment** - Identified and mitigated security risks
- **Cost Optimization** - Implemented financial controls
- **Stakeholder Management** - Balanced needs of different teams

📞 Contact & Support
Project Author: [Your Name]
Email: [fahadakmal97@gmail.com]
LinkedIn: [https://www.linkedin.com/in/fahadakmal/]
Github: [https://github.com/fahadakmal]
Portfolio: [https://aitoolshubdaily.com/]

📄 License
This project is licensed under the MIT License - see the LICENSE file for details.

🙏 Acknowledgments
AWS Documentation for IAM best practices
Terraform community for infrastructure patterns
TechStart Solutions for the business case study
⭐ If this project helped you understand IAM and Terraform, please give it a star!