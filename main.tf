module "network" {
  source                = "./modules/network"
  vpc_cidr              = var.vpc_cidr
  public_subnets_cidrs  = var.public_subnets_cidrs
  private_subnets_cidrs = var.private_subnets_cidrs
  availability_zones    = var.availability_zones
}

module "database" {
  source            = "./modules/database"
  vpc_id            = module.network.vpc_id
  subnet_ids        = module.network.private_subnet_ids
  db_name           = "mydb"
  engine            = "postgres"
  engine_version    = "16"
  instance_class    = "db.t3.micro"
  username          = "foo"
  password          = "foobarbaz"
  allocated_storage = 10
  vpc_cidr_block    = var.vpc_cidr
}
