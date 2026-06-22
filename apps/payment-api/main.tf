data "terraform_remote_state" "foundation" {
  backend = "s3"

  config = {
    bucket = var.foundation_state_bucket
    key    = var.foundation_state_key
    region = var.foundation_state_region
  }
}

data "aws_ssm_parameter" "al2023_ami" {
  name = "/aws/service/ami-amazon-linux-latest/al2023-ami-kernel-default-x86_64"
}

module "payment_api" {
  source = "../../modules/app"

  name                     = "payment-api"
  vpc_id                   = data.terraform_remote_state.foundation.outputs.vpc_id
  vpc_cidr                 = data.terraform_remote_state.foundation.outputs.vpc_cidr
  public_subnet_ids        = data.terraform_remote_state.foundation.outputs.public_subnet_ids
  private_subnets_ids      = data.terraform_remote_state.foundation.outputs.private_subnet_ids
  instance_type            = "t3.micro"
  volume_size              = 8
  ami_id                   = data.aws_ssm_parameter.al2023_ami.value
  desired_capacity         = 1
  max_size                 = 3
  min_size                 = 1
  target_group_name_prefix = "pay-"
}
