locals {
   common_tags = {
    Project = var.project
    environment = var.environment
   }

   vpc_id = data.aws_ssm_parameter.vpc_id.value
   subnet = split("," data.aws_ssm_parameter.subnet_id.value)
   sg = data.aws_ssm_parameter.backend_sg.value
}
