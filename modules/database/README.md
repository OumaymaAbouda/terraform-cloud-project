# Database Module

Ce module configure une base de donnees PostgreSQL sur AWS RDS.

## Ressources creees

- Instance Amazon RDS PostgreSQL.
- DB Subnet Group dans deux sous-reseaux prives.
- Security Group fourni par le module Security.
- Chiffrement du stockage.
- Sauvegarde automatique.
- Mot de passe genere aleatoirement.
- AWS Secrets Manager pour stocker les identifiants.

## Securite

- Base de donnees non accessible publiquement.
- Connexions autorisees uniquement depuis le Security Group applicatif.
- Stockage chiffre.
- Mot de passe genere automatiquement.

## Outputs

- db_instance_id
- db_endpoint
- db_port
- db_name
- db_secret_arn
