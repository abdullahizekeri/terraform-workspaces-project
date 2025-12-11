# 🚀 Terraform Multi-Environment Workspace Project

This project demonstrates the effective use of **Terraform Workspaces** to manage distinct environments (Dev, Staging, and Prod) using a single, reusable set of Terraform configuration files.

## 🎯 Project Goal

The primary goal is to provision a simple AWS infrastructure stack (VPC and EC2 Instance) where key parameters like instance size and network configuration are dynamically changed based on the active Terraform workspace.

## 🏛️ Architecture & Workspace Logic

| Environment | Terraform Workspace | EC2 Instance Type | VPC CIDR | Key Tag |
| :--- | :--- | :--- | :--- | :--- |
| **Development (Dev)** | `dev` | `t2.nano` (Default) | `10.10.0.0/16` | `DEV_TEST` |
| **Staging** | `staging` | `t2.nano` (Default) | `10.10.0.0/16` | `STG_QA` |
| **Production (Prod)** | `prod` | `t3.medium` (Overridden by logic) | `10.0.0.0/16` | `PROD_LIVE` |

### Dynamic Configuration (`main.tf` logic)

The configuration uses the built-in `terraform.workspace` variable to apply conditional logic:

* **Instance Type:** Production automatically uses `t3.medium`, while Dev/Staging use the default variable value (`t2.nano`).
* **VPC CIDR:** Production uses a separate CIDR (`10.0.0.0/16`) for network isolation, while Dev/Staging share a different range.
* **Resource Creation:** All resources are skipped if the active workspace is the default (`default`).

## 🛠️ Prerequisites

1.  **AWS Account:** With an IAM User configured.
2.  **AWS CLI:** Configured locally with valid credentials (`~/.aws/credentials`).
3.  **Terraform:** Installed (v1.0+ recommended).
4.  **GitHub:** (For version control).

## ☁️ State Management (Important!)

This project uses a **Remote Backend** to safely and reliably manage the Terraform state files for each environment. **Do not** store state files locally or commit them to Git.

The configuration expects an S3 bucket and a DynamoDB table (for state locking) to be set up:

```terraform
# Excerpt from providers.tf
backend "s3" {
  bucket         = "your-unique-tf-state-bucket-name" # <-- CHANGE ME
  key            = "multi-env-project/terraform.tfstate"
  region         = "us-east-1"
  encrypt        = true
  dynamodb_table = "terraform-lock-table"             # <-- CHANGE ME
}
