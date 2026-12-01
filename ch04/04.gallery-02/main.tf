

resource "aws_iam_role" "this" {
  name = "${local.namespace}-aimrole-${local.iamrole.name}"

  assume_role_policy = local.iamrole.assume_role_policy

  tags = {
    Name = "${local.namespace}-iamprole-${local.iamrole.name}"
  }
}

resource "aws_iam_role_policy_attachment" "this" {
  role       = aws_iam_role.this.name
  policy_arn = local.iamrole.policy_arn
}

resource "aws_iam_instance_profile" "this" {
  name = "${local.namespace}-iamprofile.${local.iamrole.name}"

  role = aws_iam_role.this.name

  tags = {
    Name = "${local.namespace}-iamprofile-${local.iamrole.name}"
  }
}

resource "aws_security_group" "this" {
  name = "${local.namespace}sg-instance-${local.aws_instance.name}"

  vpc_id = local.vpc_id

  ingress {
    from_port   = local.aws_instance.allow_access.port
    to_port     = local.aws_instance.allow_access.port
    protocol    = "tcp"
    cidr_blocks = local.aws_instance.allow_access.cidr_blocks
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    name = "${local.namespace}-sg-instance-${local.aws_instance.name}"
  }
}

resource "aws_instance" "this" {
  ami                         = local.aws_instance.ami
  instance_type               = local.aws_instance.instance_type
  associate_public_ip_address = local.aws_instance.associate_public_ip_address
  subnet_id                   = local.aws_instance.subnet_id

  vpc_security_group_ids = [aws_security_group.this.id]
  iam_instance_profile   = aws_iam_instance_profile.this.name

  user_data_replace_on_change = true
  user_data_base64 = local.aws_instance.user_data_base64 

  depends_on = [aws_iam_role_policy_attachment.this]

  tags = {
    "Name" = "${local.namespace}-instance-ssm-${local.aws_instance.name}"
  }
}
