module "alb" {
  source = "terraform-aws-modules/alb/aws"

  name    = "${var.project}-${var.environment}-backend-alb"
  version = "10.5.1"
  internal = ture 
  vpc_id  = local.vpc_id
  subnets = local.subnet_id
  create_security_group = false
  security_group_id = local.backend_sg

  tags = merge(
    local.common_tags,
    {
        name = "${var.project}-${var.environment}-backend-alb"
    }
  )
  }


resource "aws_lb_listener" "http" {
  load_balancer_arn = module.alb.arn 
  port              = "80"
  protocol          = "HTTP"

  default_action {
    type = "fixed-response"

    fixed_response {
      content_type = "text/plain"
      message_body = "<h1> Page not found </h1>"
      status_code  = "200"
    }
  }
}

