# VPC Module
module "vpc" {
  source         = "./modules/vpc"
  vpc_cidr       = var.vpc_cidr
  public_cidrs   = var.public_cidrs
  private_cidrs  = var.private_cidrs
}

# EC2 Module
module "ec2" {
  source     = "./modules/ec2"
  subnet_id  = module.vpc.public_subnet_id
  vpc_id     = module.vpc.vpc_id
}

# RDS Module
module "rds" {
  source     = "./modules/rds"
  subnet_ids = module.vpc.private_subnet_ids
  vpc_id     = module.vpc.vpc_id
  ec2_sg_id  = module.ec2.sg_id
}
