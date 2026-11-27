# Load Balancer Module

Ce module configure un Application Load Balancer AWS.

## Ressources creees

- Application Load Balancer public.
- Target Group pour les instances EC2.
- Listener HTTP sur le port 80.
- Health Check pour verifier la disponibilite des instances.

## Securite

- Le trafic entrant est controle par le Security Group de l'ALB.
- Les instances EC2 ne sont pas exposees directement a Internet.
- Le Target Group utilise des controles de sante.

## Outputs

- alb_id
- alb_arn
- alb_dns_name
- target_group_arn
- alb_zone_id
