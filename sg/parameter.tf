resource "aws_ssm_parameter" "bastion" {
  name = "${var.project}-${var.environment}-bastion"
  type = "String"
  value = module.bastion.sg_id
}

resource "aws_ssm_parameter" "backend_alb" {
  name = "${var.project}-${var.environment}-backend-alb"
  type = "String"
  value = module.backend_alb.sg_id
}

resource "aws_ssm_parameter" "mongodb" {
  name = "${var.project}-${var.environment}-mongodb"
  type = "String"
  value = module.mongodb.sg_id
}

resource "aws_ssm_parameter" "redis" {
  name = "${var.project}-${var.environment}-redis"
  type = "String"
  value = module.redis.sg_id
}

resource "aws_ssm_parameter" "mysql" {
  name = "${var.project}-${var.environment}-mysql"
  type = "String"
  value = module.mysql.sg_id
}

resource "aws_ssm_parameter" "rabbitmq" {
  name = "${var.project}-${var.environment}-rabbitmq"
  type = "String"
  value = module.rabbitmq.sg_id
}

resource "aws_ssm_parameter" "vpn" {
  name = "${var.project}-${var.environment}-vpn"
  type = "String"
  value = module.vpn.sg_id
}