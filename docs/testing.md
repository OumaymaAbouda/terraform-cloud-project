
# Testing and Validation

## 1. Overview

The project includes an automated test script and native
Terraform module tests.

The test suite validates the Terraform configuration
without deploying AWS resources.

## 2. Automated test script

Location:

```text
tests/run-tests.sh
```

Run:

```bash
chmod +x tests/run-tests.sh
./tests/run-tests.sh
```

## 3. Test categories

### Test 1: Module structure

Checks the presence of the seven Terraform modules:

- Network
- Security
- Load Balancer
- Compute
- Database
- Storage
- IAM

### Test 2: Environment structure

Checks the required files for:

- DEV
- TEST
- PROD

### Test 3: Terraform formatting

Runs:

```bash
terraform fmt -check -recursive
```

### Test 4: Terraform validation

Initializes and validates each environment without
connecting to the remote backend.

### Test 5: Native Terraform module tests

Runs Terraform tests using mocked AWS providers.

## 4. Network tests

Location:

```text
modules/network/tests/network.tftest.hcl
```

Tests:

- `network_topology`
- `network_without_nat`

These tests verify subnet counts, availability zones
and NAT Gateway configuration.

## 5. Security tests

Location:

```text
modules/security/tests/security.tftest.hcl
```

Tests:

- `security_default_rules`
- `security_ssh_enabled`

These tests verify security group ingress rules and
controlled SSH access.

## 6. Latest validation results

The current automated test execution completed successfully:

| Test category | Result |
|---|---|
| Module structure | PASS |
| Environment structure | PASS |
| Terraform formatting | PASS |
| DEV validation | PASS |
| TEST validation | PASS |
| PROD validation | PASS |
| Network native tests | 2 passed |
| Security native tests | 2 passed |

## 7. Testing limitations

The current test suite does not verify deployed AWS resources.

Live integration tests and deployment tests require a
deployed environment and appropriate AWS permissions.
