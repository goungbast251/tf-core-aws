

resource "aws_iam_role" "instance" {
  name = "${local.namespace}-aimrole-instance"

  assume_role_policy = local.iamrole.assume_role_policy

  tags = {
    Name = "${local.namespace}-iamprole-${local.iamrole.name}"
  }
}

resource "aws_iam_role_policy_attachment" "instance" {
  role       = aws_iam_role.instance.name
  policy_arn = local.iamrole.policy_arn
}

resource "aws_iam_instance_profile" "instance" {
  name = "${local.namespace}-iamprofile.${local.iamrole.name}"

  role = aws_iam_role.instance.name

  tags = {
    Name = "${local.namespace}-iamprofile-${local.iamrole.name}"
  }
}

resource "aws_security_group" "instance" {
  name = "${local.namespace}sg-instance"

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
    name = "${local.namespace}-sg-instance"
  }
}

resource "aws_instance" "app" {
  ami                         = local.aws_instance.ami
  instance_type               = local.aws_instance.instance_type
  associate_public_ip_address = local.aws_instance.associate_public_ip_address
  subnet_id                   = local.aws_instance.subnet_id

  vpc_security_group_ids = [aws_security_group.instance.id]
  iam_instance_profile   = aws_iam_instance_profile.instance.name

  depends_on = [aws_iam_role_policy_attachment.instance]

  tags = {
    "Name" = "${local.namespace}-instance-ssm-${local.aws_instance.name}"
  }
}
