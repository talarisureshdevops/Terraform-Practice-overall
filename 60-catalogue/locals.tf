locals {

  private_subnet_ids = split(",", data.aws_ssm_parameter.private_subnet_ids.value)[0]
  ami_id  = var.ami_id
  catalogue_sg_id = data.aws_ssm_parameter.catalogue_sg_id.value
  backend_alb_listener_arn = data.aws_ssm_parameter.backend_alb_listener_arn.value
  vpc_id = data.aws_ssm_parameter.vpc_id.value
  common_tags = {
        Project = var.project
        Environment = var.environment
        Terraform = "true"
    }
}