
# Simulation du provider AWS
mock_provider "aws" {
  mock_data "aws_availability_zones" {
    defaults = {
      names = [
        "us-east-1a",
        "us-east-1b"
      ]
    }
  }
}

# Test 1 : verifier les six sous-reseaux
run "network_topology" {
  command = plan

  variables {
    project_name = "cloud5"
    environment  = "test"
    vpc_cidr     = "10.20.0.0/16"

    public_subnet_cidrs = [
      "10.20.1.0/24",
      "10.20.2.0/24"
    ]

    app_subnet_cidrs = [
      "10.20.11.0/24",
      "10.20.12.0/24"
    ]

    db_subnet_cidrs = [
      "10.20.21.0/24",
      "10.20.22.0/24"
    ]

    enable_nat_gateway = true
  }

  assert {
    condition     = length(output.public_subnet_ids) == 2
    error_message = "Le module doit creer deux sous-reseaux publics."
  }

  assert {
    condition     = length(output.app_subnet_ids) == 2
    error_message = "Le module doit creer deux sous-reseaux applicatifs."
  }

  assert {
    condition     = length(output.db_subnet_ids) == 2
    error_message = "Le module doit creer deux sous-reseaux DB."
  }

  assert {
    condition     = length(output.availability_zones) == 2
    error_message = "Le module doit utiliser deux zones de disponibilite."
  }
}

# Test 2 : verifier la configuration sans NAT
run "network_without_nat" {
  command = plan

  variables {
    project_name = "cloud5"
    environment  = "test"
    vpc_cidr     = "10.20.0.0/16"

    public_subnet_cidrs = [
      "10.20.1.0/24",
      "10.20.2.0/24"
    ]

    app_subnet_cidrs = [
      "10.20.11.0/24",
      "10.20.12.0/24"
    ]

    db_subnet_cidrs = [
      "10.20.21.0/24",
      "10.20.22.0/24"
    ]

    enable_nat_gateway = false
  }

  assert {
    condition     = output.nat_gateway_id == null
    error_message = "Le NAT Gateway doit etre absent lorsqu'il est desactive."
  }
}
