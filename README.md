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

### 📊 IAM Structure Overview

```mermaid
graph TB
    subgraph "TechStart Solutions IAM Architecture"
        subgraph "Management Layer"
            A1[sarah.chen.cto]
            A2[mike.rodriguez.vp]
        end
        
        subgraph "Infrastructure Layer"
            B1[alex.kim.devops]
            B2[jordan.smith.devops]
            B3[taylor.brown.devops]
        end
        
        subgraph "Development Layer"
            C1[emma.wilson.dev]
            C2[david.lee.dev]
            C3[lisa.garcia.dev]
            C4[ryan.johnson.dev]
            C5[priya.patel.dev]
            C6[carlos.martinez.dev]
            C7[amy.zhang.dev]
            C8[james.taylor.dev]
        end
        
        subgraph "Security Layer"
            D1[rachel.adams.security]
            D2[kevin.wong.security]
        end
        
        subgraph "IAM Groups"
            G1[TechStart-Admins]
            G2[TechStart-DevOps]
            G3[TechStart-Developers]
            G4[TechStart-Auditors]
        end
        
        A1 --> G1
        A2 --> G1
        B1 --> G2
        B2 --> G2
        B3 --> G2
        C1 --> G3
        C2 --> G3
        C3 --> G3
        C4 --> G3
        C5 --> G3
        C6 --> G3
        C7 --> G3
        C8 --> G3
        D1 --> G4
        D2 --> G4
    end
```

### 🎯 Role-Based Access Control

| Layer | Users | Group | Access Level | Key Permissions |
|-------|-------|-------|--------------|-----------------|
| **🏢 Management** | 2 | [`TechStart-Admins`](admin-policy.tf) | Full Access (Restricted) | Administrative access with billing/root protections |
| **⚙️ Infrastructure** | 3 | [`TechStart-DevOps`](devops-policy.tf) | Infrastructure Management | EC2, VPC, CloudFormation, monitoring |
| **💻 Development** | 8 | [`TechStart-Developers`](developer-policy.tf) | Limited Development | Small instances, dev/staging S3 only |
| **🔒 Security** | 2 | [`TechStart-Auditors`](auditor-policy.tf) | Read-Only Access | Compliance monitoring, audit trails |

### 🏢 Organizational Structure

```
📁 TechStart Solutions
├── 👔 /executives/
│   ├── sarah.chen.cto
│   └── mike.rodriguez.vp
├── 🔧 /engineering/
│   ├── alex.kim.devops
│   ├── jordan.smith.devops
│   ├── taylor.brown.devops
│   ├── emma.wilson.dev
│   ├── david.lee.dev
│   ├── lisa.garcia.dev
│   ├── ryan.johnson.dev
│   ├── priya.patel.dev
│   ├── carlos.martinez.dev
│   ├── amy.zhang.dev
│   └── james.taylor.dev
└── 🛡️ /security/
    ├── rachel.adams.security
    └── kevin.wong.security
```

### 🔐 Security Boundaries

```mermaid
graph LR
    subgraph "Production Environment"
        P1[Production Resources]
        P2[Billing Controls]
        P3[Root Account]
    end
    
    subgraph "Development Environment"
        D1[Dev/Test Resources]
        D2[Limited Instances]
        D3[Staging Data]
    end
    
    subgraph "Access Controls"
        AC1[MFA Required]
        AC2[Least Privilege]
        AC3[Audit Trail]
    end
    
    P1 -.->|Denied| TechStart-Developers
    P2 -.->|Restricted| TechStart-Admins
    P3 -.->|Protected| TechStart-Admins
    
    D1 -->|Allowed| TechStart-Developers
    D2 -->|t2/t3 only| TechStart-Developers
    D3 -->|Read/Write| TechStart-Developers
    
    AC1 --> TechStart-Admins
    AC2 --> All-Groups
    AC3 --> TechStart-Auditors
```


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
Project Author: [Fahad Akmal]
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