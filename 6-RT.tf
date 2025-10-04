resource "aws_route_table" "Private-Route-table" {
  vpc_id = aws_vpc.main.id

  route {
    cidr_block     = "0.0.0.0/0"
    nat_gateway_id = aws_nat_gateway.nat.id
  }

  tags = {
    Name = "${local.env}-Private-Route-table"
  }
}

resource "aws_route_table" "Public-Route-table" {
  vpc_id = aws_vpc.main.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.gw.id
  }

  tags = {
    Name = "${local.env}-Public-Route-table"
  }
}

resource "aws_route_table_association" "Public_RTA" {
  count          = length(aws_subnet.public-subnets)
  subnet_id      = aws_subnet.public-subnets[count.index].id
  route_table_id = aws_route_table.Public-Route-table.id
}

resource "aws_route_table_association" "Private_RTA" {
  count          = length(aws_subnet.private-subnets)
  subnet_id      = aws_subnet.private-subnets[count.index].id
  route_table_id = aws_route_table.Private-Route-table.id
}

# resource "aws_route_table_association" "Public_RTA-2" {
#   gateway_id     = aws_subnet.public-subnet2.id
#   route_table_id = aws_route_table.Public-Route-table.id
# }
# resource "aws_route_table_association" "Private_RTA-2" {
#   gateway_id     = aws_subnet.private-subnet2.id
#   route_table_id = aws_route_table.Private-Route-table.id
# }