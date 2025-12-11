# Project Genesis - Terraform (BYOD 2)

Terraform configuration for Project Genesis:
- VPC, public subnet, IGW, route table
- S3 + DynamoDB remote state backend
- Key pair, security group, EC2 instance with nginx

**Do NOT** commit terraform.tfstate, tfplan, or private keys. See .gitignore.
