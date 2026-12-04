module "vpc" {
  source = "./modules/vpc"

  vpc_cidr              = "10.0.0.0/16"
  public_subnet_1_cidr  = "10.0.1.0/24"
  public_subnet_2_cidr  = "10.0.2.0/24"
  private_subnet_1_cidr = "10.0.3.0/24"
  private_subnet_2_cidr = "10.0.4.0/24"
  availability_zone_1   = "eu-north-1a"
  availability_zone_2   = "eu-north-1b"
  project_name          = "devops-status-api"

}

module "security_groups" {
  source = "./modules/security_groups"

  vpc_id       = module.vpc.vpc_id
  project_name = "devops-status-api"
}

module "alb" {
  source = "./modules/alb"

  project_name          = "devops-status-api"
  vpc_id                = module.vpc.vpc_id
  public_subnet_ids     = module.vpc.public_subnet_ids
  alb_security_group_id = module.security_groups.alb_security_group_id
}

module "ecs" {
  source                = "./modules/ecs"
  project_name          = "devops-status-api"
  image_uri             = "${var.aws_account_id}.dkr.ecr.${var.aws_region}.amazonaws.com/devops-status-api:${var.image_tag}"
  execution_role_arn    = module.iam.ecs_task_execution_role_arn
  subnet_ids            = module.vpc.private_subnet_ids
  ecs_security_group_id = module.security_groups.ecs_security_group_id
  target_group_arn      = module.alb.target_group_arn

  depends_on = [
    module.alb,
    module.vpc,
    module.iam,
    module.security_groups
  ]
}

module "iam" {
  source = "./modules/iam"

  project_name = "devops-status-api"
}
