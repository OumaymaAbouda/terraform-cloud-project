# Security Module

Ce module configure les groupes de securite AWS.

## Groupes de securite

- ALB : autorise HTTP (80) et HTTPS (443) depuis Internet.
- Application : autorise HTTP uniquement depuis le ALB.
- Database : autorise PostgreSQL uniquement depuis les instances applicatives.

## Securite

- Aucun acces public direct aux instances EC2.
- Aucun acces public direct a la base de donnees.
- SSH desactive par defaut.
- Possibilite d'autoriser une IP SSH precise avec ssh_allowed_cidr.

## Outputs

- alb_security_group_id
- app_security_group_id
- database_security_group_id
