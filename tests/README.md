
# Cloud5 - Automated Tests

This directory contains the automated test suite for the Cloud5
Terraform infrastructure project.

## Project structure

```text
tests/
├── README.md
└── run-tests.sh
```

Terraform native tests are located inside each tested module:

```text
modules/
├── network/
│   └── tests/
│       └── network.tftest.hcl
└── security/
    └── tests/
        └── security.tftest.hcl
```

## Test suites

### 1. Terraform modules

Checks that all seven Terraform modules exist:

- Network
- Security
- Load Balancer
- Compute
- Database
- Storage
- IAM

### 2. Environments

Checks the required configuration files for:

- DEV
- TEST
- PROD

### 3. Terraform formatting

Runs:

```bash
terraform fmt -check -recursive
```

### 4. Terraform validation

Initializes and validates each environment without accessing
the remote backend.

### 5. Native Terraform module tests

Uses Terraform's native testing framework and mocked AWS providers.

**Network tests:**
- Verifies the six subnets and two availability zones.
- Verifies that the NAT Gateway is absent when disabled.

**Security tests:**
- Verifies HTTP and HTTPS ingress rules on the Load Balancer.
- Verifies HTTP access for the application.
- Verifies PostgreSQL access on port 5432.
- Verifies that SSH is disabled by default.
- Verifies controlled SSH access when a CIDR is provided.

## Requirements

- Terraform >= 1.10
- Bash
- AWS provider
- Random provider

## Run the tests

From the project root:

```bash
chmod +x tests/run-tests.sh
./tests/run-tests.sh
```

## Important

These tests validate Terraform configuration and selected module
behaviors using mocked providers.

They do not deploy AWS infrastructure and do not replace
integration tests on deployed resources.
