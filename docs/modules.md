
# Terraform Modules

The Cloud5 infrastructure is divided into seven reusable
Terraform modules.

## 1. Network

Path: `modules/network/`

Responsibilities:

- Create the VPC.
- Create public, application and database subnets.
- Configure availability zones.
- Create Internet Gateway.
- Configure route tables.
- Optionally create a NAT Gateway.

## 2. Security

Path: `modules/security/`

Responsibilities:

- Create the Load Balancer security group.
- Create the application security group.
- Create the database security group.
- Restrict application traffic to the Load Balancer.
- Restrict database access to the application tier.
- Allow SSH only when an authorized CIDR is configured.

## 3. Load Balancer

Path: `modules/load-balancer/`

Responsibilities:

- Create an Application Load Balancer.
- Create a target group.
- Configure the HTTP listener.
- Connect the Load Balancer to application targets.

## 4. Compute

Path: `modules/compute/`

Responsibilities:

- Create an EC2 Launch Template.
- Configure Amazon Linux 2023.
- Configure the application instance.
- Create an Auto Scaling Group.
- Attach the EC2 IAM instance profile.
- Enable IMDSv2 and encrypted EBS storage.

## 5. Database

Path: `modules/database/`

Responsibilities:

- Provision a PostgreSQL database.
- Configure database subnet placement.
- Enable storage encryption.
- Generate database credentials.
- Store credentials in AWS Secrets Manager.

## 6. Storage

Path: `modules/storage/`

Responsibilities:

- Create an S3 bucket.
- Enable bucket versioning.
- Configure encryption.
- Block public access.
- Configure object ownership and lifecycle rules.

## 7. IAM

Path: `modules/iam/`

Responsibilities:

- Create an EC2 IAM role.
- Create an instance profile.
- Configure permissions for required AWS services.
- Apply least-privilege access policies.

## Module structure

Each module contains:

- `main.tf`: Resource definitions.
- `variables.tf`: Input variables.
- `outputs.tf`: Output values.
- `versions.tf`: Terraform and provider requirements.
- `README.md`: Module documentation.
