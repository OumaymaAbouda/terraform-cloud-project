data "aws_ami" "amazon_linux" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-2023.*-x86_64"]
  }

  filter {
    name   = "architecture"
    values = ["x86_64"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

locals {
  common_tags = {
    Project     = var.project_name
    Environment = var.environment
    ManagedBy   = "Terraform"
  }


  user_data = <<-EOF
  #!/bin/bash

  dnf update -y
  dnf install -y nginx

  systemctl enable nginx
  systemctl start nginx

  TOKEN=$(curl -s -X PUT \
    "http://169.254.169.254/latest/api/token" \
    -H "X-aws-ec2-metadata-token-ttl-seconds: 21600")

  INSTANCE_ID=$(curl -s \
    -H "X-aws-ec2-metadata-token: $TOKEN" \
    http://169.254.169.254/latest/meta-data/instance-id)

  PRIVATE_IP=$(hostname -I | awk '{print $1}')
  HOSTNAME=$(hostname)

  cat > /usr/share/nginx/html/index.html <<HTML
  <!DOCTYPE html>
  <html lang="en">
  <head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>CLOUD5 | Infrastructure Dashboard</title>

    <style>
      * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
      }

      body {
        font-family: Arial, sans-serif;
        background: #0b1120;
        color: #e2e8f0;
      }

      .layout {
        display: flex;
        min-height: 100vh;
      }

      .sidebar {
        width: 245px;
        background: #111827;
        padding: 30px 20px;
        border-right: 1px solid #263248;
      }

      .logo {
        font-size: 25px;
        font-weight: bold;
        color: #60a5fa;
        margin-bottom: 45px;
      }

      .logo span {
        color: white;
      }

      .nav-title {
        color: #64748b;
        font-size: 11px;
        margin: 25px 0 12px;
        text-transform: uppercase;
        letter-spacing: 1px;
      }

      .nav-item {
        padding: 13px;
        margin-bottom: 8px;
        border-radius: 8px;
        color: #94a3b8;
        font-size: 14px;
      }

      .nav-item.active {
        background: #1e3a5f;
        color: #60a5fa;
      }

      .main {
        flex: 1;
        padding: 35px;
        min-width: 0;
      }

      .topbar {
        display: flex;
        justify-content: space-between;
        align-items: center;
        gap: 15px;
        margin-bottom: 35px;
        flex-wrap: wrap;
      }

      h1 {
        font-size: 27px;
        margin-bottom: 8px;
      }

      .subtitle {
        color: #94a3b8;
        font-size: 13px;
      }

      .status {
        background: #12372d;
        color: #4ade80;
        padding: 10px 15px;
        border-radius: 20px;
        font-size: 12px;
      }

      .section-title {
        font-size: 17px;
        margin: 30px 0 18px;
      }

      .cards {
        display: grid;
        grid-template-columns: repeat(4, minmax(0, 1fr));
        gap: 18px;
      }

      .card {
        background: #151f32;
        border: 1px solid #263248;
        border-radius: 13px;
        padding: 23px;
      }

      .card-label {
        color: #94a3b8;
        font-size: 13px;
        margin-bottom: 16px;
      }

      .card-value {
        font-size: 32px;
        font-weight: bold;
        margin-bottom: 10px;
      }

      .card-detail {
        color: #64748b;
        font-size: 12px;
      }

      .blue { color: #60a5fa; }
      .purple { color: #c084fc; }
      .green { color: #4ade80; }
      .orange { color: #fb923c; }

      .content-grid {
        display: grid;
        grid-template-columns: 1.3fr 1fr;
        gap: 18px;
      }

      .environment {
        margin: 22px 0;
      }

      .environment-header {
        display: flex;
        justify-content: space-between;
        margin-bottom: 10px;
        font-size: 13px;
      }

      .bar {
        height: 9px;
        background: #263248;
        border-radius: 10px;
        overflow: hidden;
      }

      .bar-fill {
        height: 100%;
        border-radius: 10px;
      }

      .dev { width: 100%; background: #60a5fa; }
      .test { width: 100%; background: #c084fc; }
      .prod { width: 100%; background: #4ade80; }

      .resource-list {
        display: grid;
        grid-template-columns: repeat(2, 1fr);
        gap: 12px;
        margin-top: 18px;
      }

      .resource {
        background: #1e293b;
        border-radius: 9px;
        padding: 17px;
        font-size: 13px;
      }

      .resource strong {
        display: block;
        margin-bottom: 7px;
        color: #60a5fa;
      }

      .info-row {
        display: flex;
        justify-content: space-between;
        gap: 12px;
        padding: 15px 0;
        border-bottom: 1px solid #263248;
        font-size: 13px;
      }

      .info-row span:first-child {
        color: #94a3b8;
      }

      .info-row span:last-child {
        text-align: right;
        overflow-wrap: anywhere;
      }

      .footer {
        margin-top: 30px;
        color: #64748b;
        font-size: 12px;
        text-align: center;
      }

      @media (max-width: 1050px) {
        .cards {
          grid-template-columns: repeat(2, 1fr);
        }

        .content-grid {
          grid-template-columns: 1fr;
        }
      }

      @media (max-width: 650px) {
        .sidebar {
          display: none;
        }

        .main {
          padding: 20px;
        }

        .cards {
          grid-template-columns: 1fr;
        }
      }
    </style>
  </head>

  <body>
    <div class="layout">

      <aside class="sidebar">
        <div class="logo">CLOUD<span>5</span></div>

        <div class="nav-title">Main Menu</div>
        <div class="nav-item active">▦ Overview</div>
        <div class="nav-item">☁ Infrastructure</div>
        <div class="nav-item">⌘ Terraform</div>
        <div class="nav-item">⚙ CI/CD Pipeline</div>

        <div class="nav-title">Environments</div>
        <div class="nav-item">● Development</div>
        <div class="nav-item">● Testing</div>
        <div class="nav-item">● Production</div>

        <div class="nav-title">Monitoring</div>
        <div class="nav-item">◈ Statistics</div>
        <div class="nav-item">◷ Instance Details</div>
      </aside>

      <main class="main">

        <header class="topbar">
          <div>
            <h1>Infrastructure Dashboard</h1>
            <p class="subtitle">
              CLOUD5 | Terraform & AWS Cloud Platform
            </p>
          </div>

          <div class="status">
            ● NGINX RUNNING
          </div>
        </header>

        <h2 class="section-title">Project Overview</h2>

        <section class="cards">

          <div class="card">
            <div class="card-label">Terraform Modules</div>
            <div class="card-value blue">07</div>
            <div class="card-detail">Infrastructure modules</div>
          </div>

          <div class="card">
            <div class="card-label">Environments</div>
            <div class="card-value purple">03</div>
            <div class="card-detail">DEV / TEST / PROD</div>
          </div>

          <div class="card">
            <div class="card-label">Native Tests</div>
            <div class="card-value green">04</div>
            <div class="card-detail">Previously passed locally</div>
          </div>

          <div class="card">
            <div class="card-label">CI/CD Pipeline</div>
            <div class="card-value orange">CI</div>
            <div class="card-detail">GitHub Actions integration pending</div>
          </div>

        </section>

        <h2 class="section-title">Infrastructure Analytics</h2>

        <section class="content-grid">

          <div class="card">
            <h3>Environment Configuration</h3>

            <div class="environment">
              <div class="environment-header">
                <span>Development</span>
                <span class="blue">Configured</span>
              </div>
              <div class="bar">
                <div class="bar-fill dev"></div>
              </div>
            </div>

            <div class="environment">
              <div class="environment-header">
                <span>Testing</span>
                <span class="purple">Configured</span>
              </div>
              <div class="bar">
                <div class="bar-fill test"></div>
              </div>
            </div>

            <div class="environment">
              <div class="environment-header">
                <span>Production</span>
                <span class="green">Configured</span>
              </div>
              <div class="bar">
                <div class="bar-fill prod"></div>
              </div>
            </div>

            <p class="card-detail">
              Configuration status only. These bars do not represent
              live deployment or resource health.
            </p>
          </div>

          <div class="card">
            <h3>AWS Architecture</h3>

            <div class="resource-list">
              <div class="resource">
                <strong>VPC</strong>
                Network
              </div>

              <div class="resource">
                <strong>EC2</strong>
                Compute
              </div>

              <div class="resource">
                <strong>ALB</strong>
                Load Balancer
              </div>

              <div class="resource">
                <strong>RDS</strong>
                Database
              </div>

              <div class="resource">
                <strong>S3</strong>
                Storage
              </div>

              <div class="resource">
                <strong>IAM</strong>
                Permissions
              </div>
            </div>
          </div>

        </section>

        <h2 class="section-title">EC2 Instance Information</h2>

        <section class="card">

          <div class="info-row">
            <span>Instance ID</span>
            <span>$INSTANCE_ID</span>
          </div>

          <div class="info-row">
            <span>Hostname</span>
            <span>$HOSTNAME</span>
          </div>

          <div class="info-row">
            <span>Private IP</span>
            <span>$PRIVATE_IP</span>
          </div>

          <div class="info-row">
            <span>Web Server</span>
            <span class="green">NGINX</span>
          </div>

          <div class="info-row">
            <span>Infrastructure as Code</span>
            <span class="blue">Terraform</span>
          </div>

        </section>

        <div class="footer">
          CLOUD5 | Cloud Infrastructure Automation
          <br><br>
          Terraform · AWS · GitHub Actions · NGINX
        </div>

      </main>
    </div>
  </body>
  </html>
  HTML
EOF

}

# Launch Template
resource "aws_launch_template" "app" {
  name_prefix   = "${var.project_name}-${var.environment}-"
  image_id      = data.aws_ami.amazon_linux.id
  instance_type = var.instance_type

  vpc_security_group_ids = [
    var.app_security_group_id
  ]

  user_data = base64encode(local.user_data)

  # Association du role IAM aux instances EC2
   # Association facultative d'un profil IAM
  dynamic "iam_instance_profile" {
    for_each = var.instance_profile_name == null ? [] : [var.instance_profile_name]

    content {
      name = iam_instance_profile.value
    }
  }

  block_device_mappings {
    device_name = "/dev/xvda"

    ebs {
      volume_size           = var.root_volume_size
      volume_type           = "gp3"
      encrypted             = true
      delete_on_termination = true
    }
  }

  metadata_options {
    http_endpoint               = "enabled"
    http_tokens                 = "required"
    http_put_response_hop_limit = 1
  }

  tag_specifications {
    resource_type = "instance"

    tags = merge(local.common_tags, {
      Name = "${var.project_name}-${var.environment}-app"
    })
  }

  tags = merge(local.common_tags, {
    Name = "${var.project_name}-${var.environment}-launch-template"
  })
}

# Auto Scaling Group
resource "aws_autoscaling_group" "app" {
  name                = "${var.project_name}-${var.environment}-asg"
  min_size            = var.min_size
  max_size            = var.max_size
  desired_capacity    = var.desired_capacity
  vpc_zone_identifier = var.app_subnet_ids
  target_group_arns   = [var.target_group_arn]

  health_check_type         = "ELB"
  health_check_grace_period = 180

  launch_template {
    id      = aws_launch_template.app.id
    version = "$Latest"
  }

  tag {
    key                 = "Project"
    value               = var.project_name
    propagate_at_launch = true
  }

  tag {
    key                 = "Environment"
    value               = var.environment
    propagate_at_launch = true
  }

  tag {
    key                 = "ManagedBy"
    value               = "Terraform"
    propagate_at_launch = true
  }
}