data "aws_vpc" "this" {
  tags = { Name = "platform-${var.env}" }
}

data "aws_subnets" "private" {
  filter {
    name   = "vpc-id"
    values = [data.aws_vpc.this.id]
  }
  tags = { "kubernetes.io/role/internal-elb" = "1" }
}

module "compute" {
  source             = "../../../modules/compute"
  name               = "platform-${var.env}"
  env                = var.env
  vpc_id             = data.aws_vpc.this.id
  private_subnet_ids = data.aws_subnets.private.ids
}
