####################################################
# providers.tf
####################################################
terraform {
  required_version = ">= 1.3.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region     = "us-east-1"
  access_key = ""
  secret_key = ""
}

########################################
# VPC
########################################
module "vpc" {
  source = "./modules/vpc"

  name                 = "demoApp"
  vpc_cidr             = "10.0.0.0/16"
  public_subnet_cidrs  = ["10.0.1.0/24", "10.0.2.0/24"]
  private_subnet_cidrs = ["10.0.11.0/24", "10.0.12.0/24"]

  tags = {
    Environment = "dev"
    Project     = "example"
  }
}


########################################
# Security Groups
########################################
module "securitygroups" {
  source = "./modules/securitygroups"

  name   = "myapp"
  vpc_id = module.vpc.vpc_id

  tags = {
    Environment = "dev"
    Project     = "example"
  }
}

########################################
# IAM
########################################
module "iam" {
  source = "./modules/iam"

  name = "myapp"

  tags = {
    Environment = "dev"
    Project     = "example"
  }
}

########################################
# ALB
########################################
module "alb" {
  source = "./modules/loadbalancer"

  name               = "myapp"
  vpc_id             = module.vpc.vpc_id
  subnet_ids         = module.vpc.public_subnet_ids
  security_group_ids = [module.securitygroups.alb_sg_id]

  tags = {
    Environment = "dev"
    Project     = "example"
  }
}

########################################
# Web Tier
########################################
module "web" {
  source = "./modules/web"

  name                       = "myapp"
  image_id                   = "ami-12345678" # replace with real AMI
  instance_type_web          = "t3.micro"
  iam_instance_profile_name  = module.iam.ec2_instance_profile_name
  security_group_ids         = [module.securitygroups.web_sg_id]
  subnet_ids                 = module.vpc.public_subnet_ids
  target_group_arns          = [module.alb.target_group_arn]
  desired_capacity_web       = 2
  min_size_web               = 1

  tags = {
    Environment = "dev"
    Project     = "example"
  }
}

########################################
# App Tier
########################################
module "app" {
  source                  = "./modules/app"

  name                    = "myapp"
  image_id                = "ami-12345678"
  instance_type           = "t3.micro"
  iam_instance_profile_name = module.iam.ec2_instance_profile_name

  desired_capacity        = 2
  min_size                = 1
  max_size                = 2

  subnet_ids              = module.vpc.private_subnet_ids
  security_group_ids      = [module.securitygroups.app_sg_id]

  tags = {
    Environment = "dev"
    Project     = "example"
  }
}



########################################
# Database
########################################
module "database" {
  source = "./modules/database"

  name                  = "myapp"
  subnet_ids            = module.vpc.private_subnet_ids
  vpc_security_group_ids = [module.securitygroups.db_sg_id]
  allocated_storage     = 20
  engine                = "mysql"
  engine_version        = "8.0"
  instance_class        = "db.t3.micro"
  db_name               = "myappdb"
  db_username           = "admin"
  db_password           = "SuperSecretPassword123" # change this

  tags = {
    Environment = "dev"
    Project     = "example"
  }
}
