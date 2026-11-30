locals {
  org       = "tfcore"
  project   = "as-01"
  namespace = local.project

  aws_vpc = {
    name       = "main"
    cidr_block = "10.0.0.0/16"
  }

  aws_security_group = {
    name        = "web"
    description = "security_group_web"
  }

}

resource "aws_vpc" "main" {
  cidr_block           = local.aws_vpc.cidr_block
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Name = "${local.namespace}-vpc-${local.aws_vpc.name}"
  }
}


resource "aws_security_group" "web" {
  vpc_id      = aws_vpc.main.id
  name        = "${local.namespace}-sg-${local.aws_security_group.name}"
  description = local.aws_security_group.description

   tags = {
    Name    = "as01-sg-web"
    Role    = "web"
    Project = "as01-web"
  }
}

output "vpc" {
  value = {
    id         = aws_vpc.main.id
    cidr_block = aws_vpc.main.cidr_block
  }
}

output "sg" {
  value = {
    id     = aws_security_group.web.id
    name   = aws_security_group.web.name
    vpc_id = aws_security_group.web.vpc_id
  }
}
