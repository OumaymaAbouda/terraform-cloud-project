
# Cloud5 - Infrastructure Architecture

## 1. Overview

Cloud5 is a modular cloud infrastructure project deployed
on AWS using Terraform.

The infrastructure is organized into reusable modules and
three independent environments: DEV, TEST and PROD.

## 2. Architecture components

The project contains the following infrastructure components:

- Amazon VPC
- Internet Gateway
- Public subnets
- Application subnets
- Database subnets
- NAT Gateway
- Application Load Balancer
- EC2 Auto Scaling Group
- PostgreSQL database
- Amazon S3 storage
- IAM roles and policies
- AWS Security Groups
- AWS Secrets Manager

## 3. Network architecture

The network module provisions:

- One VPC.
- Two public subnets.
- Two application subnets.
- Two database subnets.
- Two availability zones.
- Public routing through an Internet Gateway.
- Optional private application routing through a NAT Gateway.
- Private database routing without a direct Internet route.

## 4. Application architecture

The Load Balancer module provisions an internet-facing
Application Load Balancer.

The Compute module provisions EC2 instances using a Launch
Template and an Auto Scaling Group.

The application instances are deployed in private application
subnets and use the application security group.

## 5. Database architecture

The Database module provisions a PostgreSQL database in
private database subnets.

Database credentials are managed using AWS Secrets Manager.

## 6. Storage architecture

The Storage module provisions an S3 bucket with security
configurations such as encryption, versioning and public
access blocking.

## 7. Architecture diagram

```text
                    Internet
                       |
                Internet Gateway
                       |
                Application Load
                    Balancer
                       |
             Public Subnets (AZ A/B)
                       |
                Application VPC
                       |
             Application Subnets
                       |
              EC2 Auto Scaling
                       |
              Private DB Subnets
                       |
                 PostgreSQL

       S3 Storage       IAM       Secrets Manager
```

## 8. Environment separation

The project uses three independent Terraform configurations:

- DEV
- TEST
- PROD

Each environment has its own Terraform state key.
