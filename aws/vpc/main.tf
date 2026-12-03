provider "aws" {
  region = "us-east-1"
}

module "vpc" {
  # checkov:skip=CKV_TF_1:Registry module pinned to exact version; hash pinning tracked as follow-up
  source  = "terraform-aws-modules/vpc/aws"
  version = "5.16.0" # exact pin, no ~>

  name = "cloudlab-vpc"
  cidr = "10.1.0.0/16"

  azs             = ["us-east-1a", "us-east-1b", "us-east-1c"]
  private_subnets = ["10.1.1.0/24", "10.1.2.0/24", "10.1.3.0/24"]
  public_subnets  = ["10.1.101.0/24", "10.1.102.0/24", "10.1.103.0/24"]

  enable_nat_gateway   = false # skip it, costs money
  enable_dns_hostnames = true
}
