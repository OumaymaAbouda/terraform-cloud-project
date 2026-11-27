
# Installation and Prerequisites

## 1. Requirements

The project requires:

- Linux or another supported operating system.
- Terraform CLI >= 1.10.
- AWS CLI.
- An AWS account with the required permissions.
- Bash.

## 2. Clone the project

```bash
git clone <YOUR_REPOSITORY_URL>
cd terraform-cloud-project
```

Replace `<YOUR_REPOSITORY_URL>` with the actual repository URL.

## 3. Check Terraform

```bash
terraform version
```

## 4. Check AWS CLI

```bash
aws --version
```

## 5. Configure AWS credentials

Configure credentials using the AWS-supported authentication
method provided by your environment.

For AWS Academy Learner Lab, start the lab and use its
temporary credentials as instructed by the lab.

Never commit AWS access keys or secret keys to Git.

## 6. Initialize an environment

Example for DEV:

```bash
terraform -chdir=environments/dev init
```

## 7. Validate the configuration

```bash
terraform -chdir=environments/dev validate
```

## 8. Check formatting

```bash
terraform fmt -check -recursive
```

## Important

The AWS account must have permission to create and manage
the resources used by the project.

AWS Academy policies may restrict some operations.
