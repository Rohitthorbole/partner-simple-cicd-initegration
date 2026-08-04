resource "aws_instance" "my_server" {
  ami           = data.aws_ami.latest.id
  instance_type = var.instance_type

  tags = {
    Name = "MyServer"
  }
}

resource "aws_security_group" "my_security_group" {
  name        = var.sg_name

  ingress {
    from_port   = var.from_port
    to_port     = var.to_port
    protocol    = "tcp"
    cidr_blocks = [var.ingress_cidr]
  }

  egress {
    from_port   = var.from_port
    to_port     = var.to_port
    protocol    = "-1"
    cidr_blocks = [var.egress_cidr]
  }
}

resource "aws_iam_role" "my_role" {
  name = "my_role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Principal = {
          Service = "ec2.amazonaws.com"
        }
      }
    ]
  })
}

resource "aws_instance_iam_instance_profile" "my_instance_profile" {
  name = var.instance_profile_name
  role = aws_iam_role.my_role.name
}