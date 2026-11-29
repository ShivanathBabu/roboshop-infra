resource "aws_key_pair" "OpenVPN" {
    key_name = "openvpn"
    public_key = file("D:\\DevOps\\openvpn\\openvpn.pub")
}

resource "aws_instance" "vpn" {
    ami = local.ami
    instance_type = "t3.micro"
    vpc_security_group_ids = [local.vpn]
    subnet_id = local.subnet
    user_data = file("vpn.sh")
    key_name = aws_key_pair.OpenVPN.key_name

    tags = merge(
        local.common_tags,
        {
            Name = "${var.project}-${var.environment}-vpn"
        }
    )

}
