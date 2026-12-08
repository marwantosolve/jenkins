resource "aws_route_table" "private" {
  vpc_id = aws_vpc.main.id

  route {
    cidr_block     = "0.0.0.0/0"
    nat_gateway_id = aws_nat_gateway.main.id
  }

  tags = {
    Name = "${var.env}-private-route-table"
  }
}

resource "aws_route_table_association" "private-ass-1" {
  subnet_id      = aws_subnet.prv-subnet1.id
  route_table_id = aws_route_table.private.id
}

resource "aws_route_table_association" "private-ass-2" {
  subnet_id      = aws_subnet.prv-subnet2.id
  route_table_id = aws_route_table.private.id
}
