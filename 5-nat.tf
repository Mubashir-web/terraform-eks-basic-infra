resource "aws_eip" "eip" {
  #  instance = aws_instance.web.id
  domain = "vpc"
  tags = {
    Name = "${local.env}-eip"
  }
}
resource "aws_nat_gateway" "nat" {
  allocation_id = aws_eip.eip.id
  subnet_id     = aws_subnet.public-subnets[0].id

  tags = {
    Name = "${local.env}-NAT"
  }

  # To ensure proper ordering, it is recommended to add an explicit dependency
  # on the Internet Gateway for the VPC.
  depends_on = [aws_internet_gateway.gw]
}