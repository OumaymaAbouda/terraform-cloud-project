# Compute Module

Ce module configure les ressources de calcul AWS.

## Ressources creees

- Launch Template utilisant Amazon Linux 2023.
- Instances EC2 avec volumes EBS chiffres.
- Auto Scaling Group deploye dans les sous-reseaux applicatifs prives.
- Enregistrement automatique des instances dans le Target Group.
- Installation automatique de Nginx avec User Data.

## Securite

- Les instances utilisent le Security Group applicatif.
- IMDSv2 est obligatoire.
- Les volumes EBS sont chiffres.
- Les instances sont deployees dans les sous-reseaux prives.

## Outputs

- launch_template_id
- autoscaling_group_name
- autoscaling_group_arn
- ami_id
