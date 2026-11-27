# IAM Module

Ce module configure les permissions IAM necessaires aux instances EC2.

## Ressources creees

- IAM Role pour EC2.
- IAM Policy avec permissions limitees.
- IAM Role Policy Attachment.
- IAM Instance Profile.

## Permissions accordees

### Amazon S3
- s3:ListBucket
- s3:GetObject
- s3:PutObject
- s3:DeleteObject

### AWS Secrets Manager
- secretsmanager:GetSecretValue
- secretsmanager:DescribeSecret

## Securite

- Role assume uniquement par le service EC2.
- Permissions limitees aux ressources necessaires.
- Aucune cle AWS statique dans les instances.

## Outputs

- ec2_role_arn
- ec2_role_name
- ec2_instance_profile_name
- ec2_policy_arn
