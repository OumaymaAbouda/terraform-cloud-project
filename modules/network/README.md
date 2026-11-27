# Network Module

Ce module Terraform configure le reseau AWS du projet Cloud5.

## Ressources creees

- VPC avec DNS active.
- Deux sous-reseaux publics dans deux AZ.
- Deux sous-reseaux applicatifs prives.
- Deux sous-reseaux DB prives.
- Internet Gateway.
- Tables de routage publiques et privees.
- NAT Gateway optionnel pour la sortie Internet des applications.

## Securite

- Les instances applicatives ne recoivent pas d'adresse IP publique.
- Les sous-reseaux DB ne disposent pas de route Internet.
- Le trafic Internet entrant passe par les composants publics autorises.

## Variables principales

- project_name
- environment
- vpc_cidr
- enable_nat_gateway

## Outputs

- vpc_id
- public_subnet_ids
- app_subnet_ids
- db_subnet_ids
- availability_zones
- nat_gateway_id
