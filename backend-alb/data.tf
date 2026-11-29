data "aws_ssm_parameter" "vpc_id" {
name = "${var.project}-${var.environment}-vpc"
}

data "aws_ssm_parameter" "subnet_id" {
name = "${var.project}-${var.environment}-private-subnet"
}