# ==========================================
# MODULE 1 : NETWORK
# ==========================================

module "network" {
  source = "../../modules/network"

  project_name        = var.project_name
  environment         = var.environment
  vpc_cidr            = var.vpc_cidr
  public_subnet_cidrs = var.public_subnet_cidrs
  app_subnet_cidrs    = var.app_subnet_cidrs
  db_subnet_cidrs     = var.db_subnet_cidrs
  enable_nat_gateway  = var.enable_nat_gateway
}


# ==========================================
# MODULE 2 : SECURITY
# ==========================================

module "security" {
  source = "../../modules/security"

  project_name = var.project_name
  environment  = var.environment
  vpc_id       = module.network.vpc_id

  ssh_allowed_cidr = var.ssh_allowed_cidr
}


# ==========================================
# MODULE 3 : LOAD BALANCER
# ==========================================

module "load_balancer" {
  source = "../../modules/load-balancer"

  project_name = var.project_name
  environment  = var.environment

  vpc_id                = module.network.vpc_id
  public_subnet_ids     = module.network.public_subnet_ids
  alb_security_group_id = module.security.alb_security_group_id

  health_check_path = "/"
}


# ==========================================
# MODULE 4 : DATABASE
# ==========================================

module "database" {
  source = "../../modules/database"

  project_name = var.project_name
  environment  = var.environment

  db_subnet_ids              = module.network.db_subnet_ids
  database_security_group_id = module.security.database_security_group_id

  db_name           = var.db_name
  db_username       = var.db_username
  db_instance_class = var.db_instance_class
  allocated_storage = var.allocated_storage
}


# ==========================================
# MODULE 5 : STORAGE
# ==========================================

module "storage" {
  source = "../../modules/storage"

  project_name = var.project_name
  environment  = var.environment

  bucket_name   = var.bucket_name
  force_destroy = var.force_destroy
}


# ==========================================
# MODULE 6 : IAM
# ==========================================

module "iam" {
  source = "../../modules/iam"

  project_name = var.project_name
  environment  = var.environment

  bucket_arn    = module.storage.bucket_arn
  db_secret_arn = module.database.db_secret_arn
}


# ==========================================
# MODULE 7 : COMPUTE
# ==========================================

module "compute" {
  source = "../../modules/compute"

  project_name = var.project_name
  environment  = var.environment

  instance_type = var.instance_type

  app_security_group_id = module.security.app_security_group_id
  app_subnet_ids        = module.network.app_subnet_ids
  target_group_arn      = module.load_balancer.target_group_arn

  instance_profile_name = module.iam.ec2_instance_profile_name

  min_size         = var.min_size
  max_size         = var.max_size
  desired_capacity = var.desired_capacity

  root_volume_size = var.root_volume_size
}
