# Storage Module

Ce module configure un bucket Amazon S3 pour le stockage de l'application.

## Ressources creees

- Bucket S3 dedie a l'application.
- Versioning pour conserver les anciennes versions.
- Chiffrement SSE-S3 avec AES256.
- Blocage complet de l'acces public.
- Ownership Controls.
- Lifecycle pour supprimer les anciennes versions apres 90 jours.

## Securite

- Aucun acces public autorise.
- Chiffrement des objets.
- Conservation des versions.
- Controle de la propriete des objets.

## Outputs

- bucket_id
- bucket_arn
- bucket_region
