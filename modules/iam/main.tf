locals {
  role_name = "${var.project_name}-${var.environment}-ec2-role"

  common_tags = {
    Project     = var.project_name
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}

# Role IAM pour les instances EC2
resource "aws_iam_role" "ec2" {
  name = local.role_name

  assume_role_policy = jsonencode({
    Version = "2012-10-17"

    Statement = [
      {
        Effect = "Allow"

        Principal = {
          Service = "ec2.amazonaws.com"
        }

        Action = "sts:AssumeRole"
      }
    ]
  })

  tags = local.common_tags
}

# Politique IAM avec permissions limitees
resource "aws_iam_policy" "ec2_access" {
  name        = "${var.project_name}-${var.environment}-ec2-access"
  description = "Acces limite au bucket S3 et au secret RDS"

  policy = jsonencode({
    Version = "2012-10-17"

    Statement = [
      {
        Sid    = "S3BucketAccess"
        Effect = "Allow"

        Action = [
          "s3:ListBucket"
        ]

        Resource = [
          var.bucket_arn
        ]
      },
      {
        Sid    = "S3ObjectAccess"
        Effect = "Allow"

        Action = [
          "s3:GetObject",
          "s3:PutObject",
          "s3:DeleteObject"
        ]

        Resource = [
          "${var.bucket_arn}/*"
        ]
      },
      {
        Sid    = "ReadDatabaseSecret"
        Effect = "Allow"

        Action = [
          "secretsmanager:GetSecretValue",
          "secretsmanager:DescribeSecret"
        ]

        Resource = [
          var.db_secret_arn
        ]
      }
    ]
  })

  tags = local.common_tags
}

# Attacher la politique au role EC2
resource "aws_iam_role_policy_attachment" "ec2_access" {
  role       = aws_iam_role.ec2.name
  policy_arn = aws_iam_policy.ec2_access.arn
}

# Instance Profile utilise par le Launch Template
resource "aws_iam_instance_profile" "ec2" {
  name = "${var.project_name}-${var.environment}-ec2-profile"
  role = aws_iam_role.ec2.name

  tags = local.common_tags
}
