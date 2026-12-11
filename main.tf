module "vpc" {
  source = "./vpc"
}

module "pub_subnet" {
  source = "./subnets"
  vpc_id = module.vpc.vpc_id
}

module "gateway" {
  source     = "./gateways"
  vpc_id     = module.vpc.vpc_id
  subnet_ids = module.pub_subnet.public_subnet_ids
}

module "iam" {
  source = "./iam"
}

module "security_group" {
  source = "./security-groups"
  vpc_id = module.vpc.vpc_id
}

module "eks_cluster" {
  source            = "./cluster"
  subnet_ids        = module.pub_subnet.public_subnet_ids
  security_group_id = module.security_group.security_group_id
  eks_role_arn      = module.iam.eks_role_arn
  node_role_arn     = module.iam.node_role_arn

  depends_on = [
    module.iam,
    module.gateway
  ]
}