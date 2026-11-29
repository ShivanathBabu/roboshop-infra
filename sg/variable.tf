variable "project" {
    default = "roboshop"
}

variable "environment" {
    default = "dev"
}

variable "mongodb_ports_vpn" {
    default = [22, 27017]
}

variable "redis_ports_vpn" {
    default = [22, 6379]
}

variable "mysql_port_vpn" {
    default = [22, 3306]
}

variable "rabbitmq_port_vpn" {
    default = [22, 5672]
}