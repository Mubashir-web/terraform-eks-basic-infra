# resource "aws_subnet" "private-subnet1" {
#   vpc_id     = aws_vpc.main.id
#   cidr_block = "10.0.1.0/24"
#   availability_zone = local.zone1
#   tags = {
#     Name = "${local.env}-private-${local.zone1}"
#     "kubernetes.io/role/internal-elb" = "1"
#     "kubernetes.io/cluster/${local.env}-${local.eks_name}" = "owned"
#   }
# }

# resource "aws_subnet" "private-subnet2" {
#   vpc_id     = aws_vpc.main.id
#   cidr_block = "10.0.2.0/24"
#   availability_zone = local.zone2
#   tags = {
#     Name = "${local.env}-private-${local.zone2}"
#     "kubernetes.io/role/internal-elb" = "1"
#     "kubernetes.io/cluster/${local.env}-${local.eks_name}" = "owned"
#   }
# }

resource "aws_subnet" "public-subnets" {
  count = length(local.public_cidr)
  # count             = 2
  vpc_id            = aws_vpc.main.id
  cidr_block        = element(local.public_cidr, count.index + 1)
  availability_zone = element(local.azs, count.index + 1)

  tags = {
    Name                                                   = "${local.env}-public-subnet-${count.index + 1}"
    "kubernetes.io/role/elb"                               = "1"
    "kubernetes.io/cluster/${local.env}-${local.eks_name}" = "owned"
  }
}

resource "aws_subnet" "private-subnets" {
  count = length(local.private_cidr)
  # count             = 2
  vpc_id            = aws_vpc.main.id
  cidr_block        = element(local.private_cidr, count.index + 1)
  availability_zone = element(local.azs, count.index + 1)

  tags = {
    Name                                                   = "${local.env}-private-subnet-${count.index + 1}"
    "kubernetes.io/role/internal-elb"                      = "1"
    "kubernetes.io/cluster/${local.env}-${local.eks_name}" = "owned"
  }
}


# resource "aws_subnet" "public-subnet1" {
#   vpc_id     = aws_vpc.main.id
#   cidr_block = "10.0.3.0/24"
#   availability_zone = local.zone1
#   tags = {
#     Name = "${local.env}-public-${local.zone1}"
#     "kubernetes.io/role/elb" = "1"
#     "kubernetes.io/cluster/${local.env}-${local.eks_name}" = "owned"
#   }
# }

# resource "aws_subnet" "public-subnet2" {
#   vpc_id     = aws_vpc.main.id
#   cidr_block = "10.0.4.0/24"
#   availability_zone = local.zone1
#   tags = {
#     Name = "${local.env}-public-${local.zone2}"
#     "kubernetes.io/role/elb" = "1"
#     "kubernetes.io/cluster/${local.env}-${local.eks_name}" = "owned"
#   }
# }