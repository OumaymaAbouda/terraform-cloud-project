
# Simulation du provider AWS
mock_provider "aws" {}

# TEST 1 : Verifier les regles de securite par defaut
run "security_default_rules" {
  command = plan

  variables {
    project_name     = "cloud5"
    environment      = "test"
    vpc_id           = "vpc-12345678"
    ssh_allowed_cidr = null
  }

  # Le Load Balancer doit accepter HTTP et HTTPS.
  assert {
    condition = contains(
      [for rule in aws_security_group.alb.ingress : rule.from_port],
      80
    )
    error_message = "Le Load Balancer doit autoriser HTTP sur le port 80."
  }

  assert {
    condition = contains(
      [for rule in aws_security_group.alb.ingress : rule.from_port],
      443
    )
    error_message = "Le Load Balancer doit autoriser HTTPS sur le port 443."
  }

  # Le serveur applicatif doit accepter HTTP uniquement.
  assert {
    condition     = length(aws_security_group.app.ingress) == 1
    error_message = "Le serveur applicatif ne doit avoir qu'une seule regle entrante par defaut."
  }

  assert {
    condition = contains(
      [for rule in aws_security_group.app.ingress : rule.from_port],
      80
    )
    error_message = "Le serveur applicatif doit autoriser HTTP sur le port 80."
  }

  # La base de donnees doit accepter PostgreSQL.
  assert {
    condition = contains(
      [for rule in aws_security_group.database.ingress : rule.from_port],
      5432
    )
    error_message = "La base de donnees doit autoriser PostgreSQL sur le port 5432."
  }

  # SSH doit etre absent par defaut.
  assert {
    condition = !contains(
      [for rule in aws_security_group.app.ingress : rule.from_port],
      22
    )
    error_message = "SSH doit etre desactive par defaut."
  }
}

# TEST 2 : Verifier l'activation controlee de SSH
run "security_ssh_enabled" {
  command = plan

  variables {
    project_name     = "cloud5"
    environment      = "test"
    vpc_id           = "vpc-12345678"
    ssh_allowed_cidr = "203.0.113.10/32"
  }

  assert {
    condition = contains(
      [for rule in aws_security_group.app.ingress : rule.from_port],
      22
    )
    error_message = "SSH doit etre autorise lorsque le CIDR est renseigne."
  }

  assert {
    condition = contains(
      flatten([
        for rule in aws_security_group.app.ingress : rule.cidr_blocks
      ]),
      "203.0.113.10/32"
    )
    error_message = "SSH doit etre limite au CIDR autorise."
  }
}
