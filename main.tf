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

data "aws_ssm_parameter" "al2023_ami" {
  name = "/aws/service/ami-amazon-linux-latest/al2023-ami-kernel-default-x86_64"
}

module "app" {
  source               = "./modules/app"
  public_subnet_ids    = module.network.public_subnet_ids
  vpc_id               = module.network.vpc_id
  vpc_cidr             = var.vpc_cidr
  public_subnets_cidrs = var.public_subnets_cidrs
  instance_type        = "t3.micro"
  volume_size          = 8
  ami_id               = data.aws_ssm_parameter.al2023_ami.value
  private_subnets_ids  = module.network.private_subnet_ids
  availability_zones   = var.availability_zones
  desired_capacity     = 1
  max_size             = 3
  min_size             = 1
}
