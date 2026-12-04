#Consulta la identidad asociada a la cuenta AWS
data "aws_caller_identity" "current" {}

#Comunica el account_id al modulo storage
module "storage" {
  source         = "./modules/storage"
  aws_account_id = data.aws_caller_identity.current.account_id
}

module "network" {
  source             = "./modules/network"
  vpc_cidr           = var.vpc_cidr
  subnet_a_cidr      = var.subnet_a_cidr
  subnet_b_cidr      = var.subnet_b_cidr
  availability_zones = var.availability_zones
}

module "security" {
  source = "./modules/security"
  vpc_id = module.network.vpc_id
}

module "load_balancer" {
  source = "./modules/load_balancer"
  subnet_ids = [
    module.network.subnet_a_id,
    module.network.subnet_b_id
  ]
  vpc_id                = module.network.vpc_id
  alb_security_group_id = module.security.alb_security_group_id
}

#Locals para el portal
locals {
  portal_u3_config = {
    student             = var.alumno
    course              = var.curso
    x                   = var.x
    build               = var.build_ref
    app_version         = var.portal_version
    account_id          = data.aws_caller_identity.current.account_id
    aws_region          = var.aws_region
    asg_name            = var.portal_asg_name
    target_group_arn    = module.load_balancer.target_group_arn
    coord_bucket        = module.storage.portal_control_bucket_name
    coord_prefix        = var.portal_control_prefix
    instance_limit      = 6
    replacement_reserve = var.replacement_reserve
    max_load_seconds    = var.max_load_seconds
    max_cpu_percent     = var.max_cpu_percent
    max_workers         = var.max_workers
  }
}


module "compute" {
  source = "./modules/compute"

  subnet_a_id           = module.network.subnet_a_id
  subnet_b_id           = module.network.subnet_b_id
  ec2_security_group_id = module.security.ec2_security_group_id
  target_group_arn      = module.load_balancer.target_group_arn

  portal_config_b64 = base64encode(jsonencode(local.portal_u3_config))
  portal_asg_name   = var.portal_asg_name
}
