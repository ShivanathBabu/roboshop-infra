locals {
  common_tags = {
    project = var.project
    environment = var.environment
  }

  vpn = data.aws_ssm_parameter.vpn_sg_id.value
  ami = data.aws_ami.openvpn.id
  subnet = split (",", data.aws_ssm_parameter.public_subnet.value)[0]
}