data "aws_ssm_parameter" "public_subnet" {
name = "${var.project}-${var.environment}-public-subnet"
}


data "aws_ssm_parameter" "vpn_sg_id" {
  name = "${var.project}-${var.environment}-vpn"
}

data "aws_ami" "openvpn" {
  owners      = ["679593333241"] # Replace with the correct AWS Account ID
  most_recent = true

  filter {
    name   = "name"
    values = ["OpenVPN Access Server Community Image-fe8020db-*"]
    #OpenVPN Access Server Community Image-fe8020db-5343-4c43-9e65-5ed4a825c931
  }

  filter {
    name   = "root-device-type"
    values = ["ebs"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}