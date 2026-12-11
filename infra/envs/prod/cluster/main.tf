module "network" {
  source             = "../../../modules/network"
  name               = "platform-${var.env}"
  vpc_cidr           = var.vpc_cidr
  azs                = var.azs
  single_nat_gateway = var.env != "prod"
}

module "cluster" {
  source               = "../../../modules/cluster"
  name                 = "platform-${var.env}"
  kubernetes_version   = var.kubernetes_version
  private_subnet_ids   = module.network.private_subnet_ids
  node_instance_types  = var.node_instance_types
  node_min_size        = var.node_min_size
  node_max_size        = var.node_max_size
  capacity_type        = var.env == "prod" ? "ON_DEMAND" : "SPOT"
  public_endpoint      = var.env != "prod"
  public_access_cidrs  = var.public_access_cidrs
  admin_principal_arns = var.admin_principal_arns
}

module "registry" {
  source       = "../../../modules/registry"
  repositories = var.env == "dev" ? ["myapp"] : []
}
