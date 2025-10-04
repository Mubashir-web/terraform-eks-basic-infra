locals {
  env          = "demo"
  vpc_cidr     = "10.0.0.0/16"
  region       = "us-east-2"
  zone1        = "us-east-2a"
  zone2        = "us-east-2b"
  eks_name     = "eks cluster"
  eks_version  = "1.29"
  azs          = ["us-east-2a", "us-east-2b"]
  public_cidr  = ["10.0.1.0/24", "10.0.2.0/24"]
  private_cidr = ["10.0.10.0/24", "10.0.20.0/24"]
}