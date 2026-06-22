module "alb" {
  source = "terraform-aws-modules/alb/aws"

  name    = "my-alb"
  vpc_id  = var.vpc_id
  subnets = var.public_subnet_ids

  # Security Group
  security_group_ingress_rules = {
    all_http = {
      from_port   = 80
      to_port     = 80
      ip_protocol = "tcp"
      description = "HTTP web traffic"
      cidr_ipv4   = "0.0.0.0/0"
    }
  }
  security_group_egress_rules = {
    all = {
      ip_protocol = "-1"
      cidr_ipv4   = var.vpc_cidr
    }
  }

  listeners = {
    ex-https = {
      port            = 80
      protocol        = "HTTP"

      forward = {
        target_group_key = "ex-instance"
      }
    }
  }

  target_groups = {
    ex-instance = {
      name_prefix      = "h1"
      protocol         = "HTTP"
      port             = 80
      target_type      = ""
      target_id        = "i-0f6d38a07d50d080f"
    }
  }

  tags = {
    Environment = "Development"
  }
}

resource "aws_launch_template" "private" {
  name = "my-launch-template"

  block_device_mappings {
    device_name = "/dev/sdf"

    ebs {
      volume_size = var.volume_size
    }
  }

  ebs_optimized = true
  image_id = var.ami_id
  instance_initiated_shutdown_behavior = "terminate"
  instance_type = var.instance_type

  network_interfaces {
    associate_public_ip_address = false
  }

  vpc_security_group_ids = [aws_security_group.ec2.id]

  tag_specifications {
    resource_type = "instance"

    tags = {
      Name = "test"
    }
  }

  user_data = filebase64("${path.module}/data.sh")
}

resource "aws_autoscaling_group" "private" {
  availability_zones = var.availability_zones
  vpc_zone_identifier = var.private_subnets_ids
  desired_capacity   = var.desired_capacity
  max_size           = var.max_size
  min_size           = var.min_size

  launch_template {
    id      = aws_launch_template.private.id
    version = "$Latest"
  }
}