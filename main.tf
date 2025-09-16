provider "aws" {
  region = "us-east-1"
}

module "vpc" {
  source             = "./modules/vpc"
  environment        = "dev"
  vpc_cidr           = "10.0.0.0/16"
  availability_zones = ["us-east-1a", "us-east-1b"]
}

module "subnets" {
  source = "./modules/subnets"
}

module "internet_gateway" {
  source = "./modules/internet-gateway"
}
