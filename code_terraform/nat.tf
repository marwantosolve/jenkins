resource "aws_nat_gateway" "main" {
  allocation_id = aws_eip.nat_eip.id
  subnet_id     = aws_subnet.pub-subnet1.id

  tags = {
    Name = "${var.env}-nat"
  }
}
