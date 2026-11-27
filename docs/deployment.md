
# Deployment Guide

## 1. Deployment strategy

Cloud5 separates infrastructure configuration into DEV,
TEST and PROD environments.

Deployment must follow an approval and validation process.

## 2. Initialize the selected environment

Example:

```bash
terraform -chdir=environments/dev init
```

## 3. Validate the configuration

```bash
terraform -chdir=environments/dev validate
```

## 4. Review the execution plan

```bash
terraform -chdir=environments/dev plan
```

Review all proposed changes before proceeding.

## 5. Apply infrastructure changes

Only after reviewing the plan, confirming AWS permissions
and checking the expected costs:

```bash
terraform -chdir=environments/dev apply
```

Terraform asks for confirmation before applying changes
unless automatic approval is explicitly configured.

## 6. Review outputs

After a successful deployment:

```bash
terraform -chdir=environments/dev output
```

## 7. Production deployment

Production changes must be reviewed and approved before
execution.

Never apply production changes without checking the plan,
permissions, security configuration and estimated AWS costs.

## Current project status

Configuration validation and selected mocked module tests
have been performed.

A successful deployment to AWS has not yet been confirmed.
