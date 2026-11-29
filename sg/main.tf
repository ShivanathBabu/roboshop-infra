module "frontend" {
  source = "git::https://github.com/ShivanathBabu/roboshop-sg.git"
  sg_name = "frontend"
  sg_description = "allow-all"
  project = var.project
  environment = var.environment
  vpc_id = local.vpc
}

module "catalogue" {
  source = "git::https://github.com/ShivanathBabu/roboshop-sg.git"
  sg_name = "catalogue"
  sg_description = "catalogue-allow-all"
  project = var.project
  environment = var.environment
  vpc_id = local.vpc
}

module "user" {
  source = "git::https://github.com/ShivanathBabu/roboshop-sg.git"
  sg_name = "user"
  sg_description = "user-allow-all"
  project = var.project
  environment = var.environment
  vpc_id = local.vpc
}

module "cart" {
  source = "git::https://github.com/ShivanathBabu/roboshop-sg.git"
  sg_name = "cart"
  sg_description = "cart-allow-all"
  project = var.project
  environment = var.environment
  vpc_id = local.vpc
}

module "shipping" {
  source = "git::https://github.com/ShivanathBabu/roboshop-sg.git"
  sg_name = "shipping"
  sg_description = "shipping-allow-all"
  project = var.project
  environment = var.environment
  vpc_id = local.vpc
}

module "payment" {
  source = "git::https://github.com/ShivanathBabu/roboshop-sg.git"
  sg_name = "payment"
  sg_description = "payment-allow-all"
  project = var.project
  environment = var.environment
  vpc_id = local.vpc
}

module "bastion" {
  source = "git::https://github.com/ShivanathBabu/roboshop-sg.git"
  sg_name = "bastion"
  sg_description = "bastion-allow-all"
  project = var.project
  environment = var.environment
  vpc_id = local.vpc
}


module "vpn" {
  source = "git::https://github.com/ShivanathBabu/roboshop-sg.git"
  sg_name = "vpn"
  sg_description = "vpn-allow-all"
  project = var.project
  environment = var.environment
  vpc_id = local.vpc
}


module "frontend_alb" {
  source = "git::https://github.com/ShivanathBabu/roboshop-sg.git"
  sg_name = "frontend_alb"
  sg_description = "frontend-alb-allow-all"
  project = var.project
  environment = var.environment
  vpc_id = local.vpc
}

module "backend_alb" {
  source = "git::https://github.com/ShivanathBabu/roboshop-sg.git"
  sg_name = "backend_alb"
  sg_description = "backend-alb-allow-all"
  project = var.project
  environment = var.environment
  vpc_id = local.vpc
}

module "mongodb" {
  source = "git::https://github.com/ShivanathBabu/roboshop-sg.git"
  sg_name = "mongodb"
  sg_description = "mongodb-sg"
  project = var.project
  environment = var.environment
  vpc_id = local.vpc
}

module "redis" {
  source = "git::https://github.com/ShivanathBabu/roboshop-sg.git"
  sg_name = "redis"
  sg_description = "redis-sg"
  project = var.project
  environment = var.environment
  vpc_id = local.vpc
}

module "mysql" {
  source = "git::https://github.com/ShivanathBabu/roboshop-sg.git"
  sg_name = "mysql"
  sg_description = "mysql-sg"
  project = var.project
  environment = var.environment
  vpc_id = local.vpc
}

module "rabbitmq" {
  source = "git::https://github.com/ShivanathBabu/roboshop-sg.git"
  sg_name = "rabbitmq"
  sg_description = "rabbitmq-sg"
  project = var.project
  environment = var.environment
  vpc_id = local.vpc
}




resource "aws_security_group_rule" "frontend_fronted_alb" {
  type = "ingress"
  from_port = "443"
  to_port = "443"
  protocol = "tcp"
  cidr_blocks = ["0.0.0.0/0"]
  security_group_id = module.frontend_alb.sg_id
}

resource "aws_security_group_rule" "frontend_backend_alb" {
  type = "ingress"
  from_port = "80"
  to_port = "80"
  protocol = "tcp"
  cidr_blocks = ["0.0.0.0/0"]
  security_group_id = module.backend_alb.sg_id
}

resource "aws_security_group_rule" "bastion_ssh" {
  type = "ingress"
  from_port = "22"
  to_port = "22"
  protocol = "tcp"
  cidr_blocks = ["0.0.0.0/0"]
  security_group_id = module.bastion.sg_id
}

resource "aws_security_group_rule" "backend_alb_bastion" {
  type = "ingress"
  from_port = "80"
  to_port = "80"
  protocol = "tcp"
  source_security_group_id = module.bastion.sg_id
  security_group_id = module.backend_alb.sg_id
}

resource "aws_security_group_rule" "vpn_ssh" {
  type = "ingress"
  from_port = "22"
  to_port = "22"
  protocol = "tcp"
  cidr_blocks = ["0.0.0.0/0"]
  security_group_id = module.vpn.sg_id
}

resource "aws_security_group_rule" "vpn_1194" {
  type = "ingress"
  from_port = "1194"
  to_port = "1194"
  protocol = "tcp"
  cidr_blocks = ["0.0.0.0/0"]
  security_group_id = module.vpn.sg_id
}

resource "aws_security_group_rule" "vpn_943" {
  type = "ingress"
  from_port = "943"
  to_port = "943"
  protocol = "tcp"
  cidr_blocks = ["0.0.0.0/0"]
  security_group_id = module.vpn.sg_id
}

resource "aws_security_group_rule" "vpn_http" {
  type = "ingress"
  from_port = "443"
  to_port = "443"
  protocol = "tcp"
  cidr_blocks = ["0.0.0.0/0"]
  security_group_id = module.vpn.sg_id
}


#vpn ssh to databases

resource "aws_security_group_rule" "mongodb_vpn_ssh" {
  count = length(var.mongodb_ports_vpn)
  type = "ingress"
  from_port = var.mongodb_ports_vpn[count.index]
  to_port = var.mongodb_ports_vpn[count.index]
  protocol = "tcp"
  source_security_group_id = module.vpn.sg_id
  security_group_id = module.mongodb.sg_id
}

resource "aws_security_group_rule" "redis_vpn_ssh" {
  count = length(var.redis_ports_vpn)
  type = "ingress"
  from_port = var.redis_ports_vpn[count.index]
  to_port = var.redis_ports_vpn[count.index]
  protocol = "tcp"
  source_security_group_id = module.vpn.sg_id
  security_group_id = module.redis.sg_id
}

resource "aws_security_group_rule" "mysql_vpn_ssh" {
  count = length(var.mysql_port_vpn)
  type = "ingress"
  from_port = var.mysql_port_vpn[count.index]
  to_port = var.mysql_port_vpn[count.index]
  protocol = "tcp"
  source_security_group_id = module.vpn.sg_id
  security_group_id = module.mysql.sg_id
}

resource "aws_security_group_rule" "rabbitmq_vpn_ssh" {
  count = length(var.rabbitmq_port_vpn)
  type = "ingress"
  from_port = var.rabbitmq_port_vpn[count.index]
  to_port = var.rabbitmq_port_vpn[count.index]
  protocol = "tcp"
  source_security_group_id = module.vpn.sg_id
  security_group_id = module.rabbitmq_port_vpn
}


