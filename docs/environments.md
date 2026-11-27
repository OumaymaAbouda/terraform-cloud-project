
# Terraform Environments

Cloud5 uses three separate environments.

## 1. DEV

Path: `environments/dev/`

Purpose:

- Development and configuration changes.
- Initial infrastructure validation.
- Testing infrastructure modifications.

## 2. TEST

Path: `environments/test/`

Purpose:

- Pre-production configuration.
- Validation of infrastructure changes.
- Testing before production deployment.

## 3. PROD

Path: `environments/prod/`

Purpose:

- Production infrastructure configuration.
- Deployment of approved changes.

## Environment isolation

Each environment has its own Terraform configuration
and state key.

| Environment | State key |
|---|---|
| DEV | `dev/terraform.tfstate` |
| TEST | `test/terraform.tfstate` |
| PROD | `prod/terraform.tfstate` |

The environments use the same configured S3 backend bucket
but maintain separate state files.

## Configuration files

Each environment contains:

- `main.tf`
- `variables.tf`
- `outputs.tf`
- `provider.tf`
- `versions.tf`
- `backend.tf`
- `terraform.tfvars`

## Configuration differences

Environment-specific values are defined in `terraform.tfvars`.

These include:

- Environment name.
- S3 bucket name.
- EC2 instance type.
- Auto Scaling desired, minimum and maximum capacity.
- Database instance class and storage.
- NAT Gateway setting.

Review the variables in each environment before deployment.
