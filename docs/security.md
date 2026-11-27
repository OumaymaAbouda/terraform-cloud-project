
# Security Design

## 1. Network security

The infrastructure uses separate subnet tiers:

- Public subnets for the Load Balancer.
- Private application subnets for EC2 instances.
- Private database subnets for PostgreSQL.

The database subnets do not have a direct Internet route.

## 2. Security Groups

The security module defines three security groups.

### Load Balancer

- HTTP: TCP 80.
- HTTPS: TCP 443.
- Outbound traffic: allowed.

### Application

- HTTP: TCP 80 from the Load Balancer security group.
- SSH: optional and restricted to a configured CIDR.
- Outbound traffic: allowed.

### Database

- PostgreSQL: TCP 5432 from the application security group.
- Outbound traffic: allowed.

## 3. IAM

The IAM module creates an EC2 role and instance profile
with permissions intended for the application infrastructure.

The principle of least privilege should be maintained.

## 4. Database credentials

Database credentials are generated and stored using
AWS Secrets Manager.

They should never be hardcoded in Terraform files
or committed to version control.

## 5. Storage security

The S3 bucket configuration includes:

- Server-side encryption.
- Versioning.
- Public access blocking.
- Object ownership controls.

## 6. Compute security

The EC2 configuration includes:

- IMDSv2.
- Encrypted EBS storage.
- An IAM instance profile.

## 7. Operational recommendations

- Do not commit credentials or secret files.
- Restrict SSH access to trusted IP addresses.
- Review IAM permissions regularly.
- Review Terraform plans before applying changes.
- Protect remote Terraform state.
- Use HTTPS with a valid certificate before exposing
  production traffic over HTTPS.

## Important HTTPS note

An HTTPS security group rule alone does not configure
an HTTPS listener or a TLS certificate.

Verify the Load Balancer listener and certificate
configuration before claiming end-to-end HTTPS support.
