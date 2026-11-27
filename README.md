# CLOUD5 — Conception et déploiement automatisé d'une plateforme Cloud

![Terraform](https://img.shields.io/badge/Terraform-1.14.8-7B42BC?logo=terraform)
![AWS](https://img.shields.io/badge/Cloud-AWS-orange?logo=amazonaws)
![Linux](https://img.shields.io/badge/OS-Linux-FCC624?logo=linux)
![CI/CD](https://img.shields.io/badge/CI%2FCD-GitHub_Actions-blue?logo=githubactions)

## 1. Présentation du projet

CLOUD5 est un projet académique portant sur la conception d'une infrastructure Cloud AWS à l'aide de Terraform.

L'objectif principal est de construire une architecture Cloud modulaire, sécurisée, automatisée et évolutive, en appliquant les bonnes pratiques de l'Infrastructure as Code (IaC).

Le projet repose sur une organisation en trois environnements indépendants :

- **DEV** : environnement de développement.
- **TEST** : environnement de test et de validation.
- **PROD** : environnement de production.

Il comprend également une suite de tests automatisés et une préparation à l'intégration continue avec GitHub Actions.

## 2. Objectifs

- Concevoir une infrastructure AWS avec Terraform.
- Organiser le code en modules réutilisables.
- Séparer les environnements DEV, TEST et PROD.
- Mettre en place un réseau virtuel avec des sous-réseaux publics et privés.
- Sécuriser les communications avec des groupes de sécurité.
- Préparer une architecture applicative évolutive.
- Configurer un équilibreur de charge.
- Préparer une base de données PostgreSQL.
- Mettre en place un stockage S3 sécurisé.
- Gérer les permissions avec AWS IAM.
- Automatiser les vérifications et les tests Terraform.

## 3. Technologies utilisées

| Technologie | Utilisation |
|---|---|
| AWS | Infrastructure Cloud |
| Terraform | Infrastructure as Code |
| Amazon VPC | Réseau virtuel |
| Amazon EC2 | Instances de calcul |
| Application Load Balancer | Répartition du trafic |
| Amazon RDS | Base de données PostgreSQL |
| Amazon S3 | Stockage objet |
| AWS IAM | Gestion des identités et permissions |
| AWS Secrets Manager | Gestion des secrets |
| Git | Gestion des versions |
| GitHub | Hébergement du code |
| GitHub Actions | Automatisation CI/CD |
| Linux | Environnement de travail |
| Bash | Scripts d'automatisation |

## 4. Architecture du projet

L'infrastructure est organisée autour d'un réseau VPC réparti sur deux zones de disponibilité.

Elle comprend :
- Deux sous-réseaux publics.
- Deux sous-réseaux applicatifs privés.
- Deux sous-réseaux privés destinés à la base de données.
- Un Internet Gateway.
- Des tables de routage.
- Un Application Load Balancer.
- Un groupe Auto Scaling pour les instances EC2.
- Une base de données PostgreSQL.
- Un bucket S3 sécurisé.

### Schéma logique

\`\`\`text
                         INTERNET
                            |
                     Internet Gateway
                            |
                     PUBLIC SUBNETS
                            |
                 Application Load Balancer
                            |
                    APP PRIVATE SUBNETS
                            |
                  Auto Scaling Group
                      EC2 / Nginx
                            |
                     DB PRIVATE SUBNETS
                            |
                     Amazon RDS
                      PostgreSQL

              S3 Storage     IAM     Secrets Manager
\`\`\`

## 5. Structure du dépôt

\`\`\`text
terraform-cloud-project/
│
├── bootstrap/
│   ├── main.tf
│   ├── outputs.tf
│   ├── variables.tf
│   └── versions.tf
│
├── modules/
│   ├── network/
│   ├── security/
│   ├── load-balancer/
│   ├── compute/
│   ├── database/
│   ├── storage/
│   └── iam/
│
├── environments/
│   ├── dev/
│   ├── test/
│   └── prod/
│
├── tests/
│   ├── run-tests.sh
│   └── README.md
│
├── docs/
│   ├── README.md
│   ├── architecture.md
│   ├── modules.md
│   ├── environments.md
│   ├── installation.md
│   ├── deployment.md
│   ├── security.md
│   └── testing.md
│
├── .gitignore
└── README.md
\`\`\`

## 6. Modules Terraform

Le projet est composé de sept modules indépendants et réutilisables.

| Module | Description |
|---|---|
| Network | Création du VPC, des sous-réseaux, des passerelles et du routage |
| Security | Configuration des groupes de sécurité |
| Load Balancer | Création de l'Application Load Balancer et du Target Group |
| Compute | Configuration des instances EC2, Launch Template et Auto Scaling |
| Database | Création d'une base de données PostgreSQL sur Amazon RDS |
| Storage | Création et sécurisation d'un bucket Amazon S3 |
| IAM | Gestion des rôles, profils et permissions AWS |

## 7. Gestion des environnements

Les configurations sont séparées afin d'éviter le mélange des ressources entre les différents environnements.

| Environnement | Objectif | Configuration |
|---|---|---|
| DEV | Développement | Capacité minimale |
| TEST | Validation | Tests de configuration |
| PROD | Production | Capacité supérieure |

Chaque environnement possède :
- Ses propres fichiers Terraform.
- Ses propres variables.
- Son propre fichier `terraform.tfvars`.
- Son propre fichier de verrouillage des providers.
- Sa propre clé d'état Terraform distant.

### Backend distant

Le projet utilise un backend S3 pour stocker les états Terraform.

Les clés sont séparées par environnement :

\`\`\`text
dev/terraform.tfstate
test/terraform.tfstate
prod/terraform.tfstate
\`\`\`

Le bucket de stockage distant configuré est :

\`\`\`text
cloud5-tfstate-216518267075-2026
\`\`\`

## 8. Sécurité

La sécurité est prise en compte dans la conception de l'infrastructure.

Les mécanismes prévus comprennent :

- Isolation des ressources dans des sous-réseaux privés.
- Groupes de sécurité limitant les flux réseau.
- Accès SSH désactivé par défaut.
- Chiffrement des volumes EBS.
- Chiffrement du stockage S3.
- Blocage de l'accès public au bucket S3.
- Gestion des permissions avec IAM.
- Utilisation d'IMDSv2 pour les instances EC2.
- Stockage du mot de passe de la base de données dans AWS Secrets Manager.

**Remarque :** le groupe de sécurité de l'Application Load Balancer autorise le port 443, mais un listener HTTPS et un certificat TLS doivent être configurés pour fournir effectivement un accès HTTPS.

## 9. Tests et validation

Une suite de tests automatisés est disponible dans le dossier `tests/`.

### Lancer les tests

Depuis la racine du projet :

\`\`\`bash
chmod +x tests/run-tests.sh
./tests/run-tests.sh
\`\`\`

### Vérifications réalisées

Le script vérifie :

1. La présence des sept modules Terraform.
2. La présence des environnements DEV, TEST et PROD.
3. Le formatage du code Terraform.
4. L'initialisation des configurations sans backend.
5. La validation des configurations Terraform.
6. L'exécution des tests natifs du module Network.
7. L'exécution des tests natifs du module Security.

### Résultats des tests

Les vérifications automatisées ont été exécutées avec succès.

Les tests natifs Terraform couvrent actuellement :

- La topologie réseau.
- La désactivation du NAT Gateway.
- Les règles de sécurité par défaut.
- L'activation conditionnelle de l'accès SSH.

Les autres modules ne disposent pas encore de tests natifs dédiés.

## 10. Installation et utilisation

### Prérequis

- Un environnement Linux.
- Terraform installé.
- Un compte AWS.
- AWS CLI configuré.
- Git installé.

### Cloner le dépôt

\`\`\`bash
git clone <URL_DU_DEPOT_GITHUB>
cd terraform-cloud-project
\`\`\`

### Préparer l'environnement DEV

Copier le fichier d'exemple :

\`\`\`bash
cp environments/dev/terraform.tfvars.example \
   environments/dev/terraform.tfvars
\`\`\`

Adapter les variables selon la configuration AWS souhaitée.

### Initialiser Terraform

\`\`\`bash
cd environments/dev
terraform init
\`\`\`

### Vérifier la configuration

\`\`\`bash
terraform fmt -check
terraform validate
\`\`\`

### Prévisualiser les changements

\`\`\`bash
terraform plan
\`\`\`

La commande `terraform plan` permet de visualiser les ressources qui seraient créées, modifiées ou supprimées avant toute opération de déploiement.

## 11. Documentation

Une documentation détaillée est disponible dans le dossier `docs/`.

| Document | Description |
|---|---|
| [README](docs/README.md) | Présentation de la documentation |
| [Architecture](docs/architecture.md) | Architecture générale |
| [Modules](docs/modules.md) | Description des modules |
| [Environnements](docs/environments.md) | Organisation DEV, TEST et PROD |
| [Installation](docs/installation.md) | Procédure d'installation |
| [Déploiement](docs/deployment.md) | Procédure de déploiement |
| [Sécurité](docs/security.md) | Mesures de sécurité |
| [Tests](docs/testing.md) | Tests et validation |

## 12. État actuel du projet

Les éléments suivants ont été réalisés :

- [x] Création de la structure du projet.
- [x] Développement des sept modules Terraform.
- [x] Configuration des environnements DEV, TEST et PROD.
- [x] Configuration du backend distant S3.
- [x] Création des tests natifs Network et Security.
- [x] Création du script de tests automatisés.
- [x] Création de la documentation technique.
- [x] Création des fichiers `.gitignore`.
- [x] Création des fichiers `terraform.tfvars.example`.
- [x] Validation des configurations Terraform.
- [x] Exécution réussie de la suite de tests automatisés.

### Éléments à poursuivre

- [ ] Création du workflow GitHub Actions.
- [ ] Publication du projet sur GitHub.
- [ ] Tests complémentaires pour les autres modules.
- [ ] Vérification des permissions AWS dans l'environnement de déploiement.
- [ ] Déploiement réel après vérification des coûts et des autorisations.

**Important :** les validations et tests réalisés ne signifient pas que l'infrastructure complète a été déployée sur AWS. Aucun déploiement complet n'est confirmé à ce stade.

## 13. Auteur

**Projet académique : CLOUD5**

Parcours : Ingénierie Cloud et Réseaux

Établissement : EPI Digital School — Sousse, Tunisie
