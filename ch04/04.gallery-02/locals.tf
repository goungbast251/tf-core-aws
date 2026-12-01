locals {
  org     = "tf-core"
  project = "gallery"

  namespace = "${local.org}-${local.project}"

  vpc_id = data.aws_vpc.default.id

  iamrole = {
    name               = "this"
    assume_role_policy = data.aws_iam_policy_document.ec2_assume_role.json

    policy_arn = data.aws_iam_policy.ssm_instance_core.arn
  }

  aws_instance = {
    name                        = "app"
    associate_public_ip_address = true
    subnet_id                   = data.aws_subnets.default.ids[0]

    ami           = data.aws_ami.amazon_linux.id
    instance_type = var.instance_type

    user_data_base64 = base64encode(templatefile("templates/user_data.sh.tpl", {
      profile = "dev"
      server_port = 8080
    }))

    allow_access = {
      port        = var.service_port
      cidr_blocks = var.cidr_blocks
    }
  }


}

