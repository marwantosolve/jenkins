resource "aws_subnet" "prv-subnet1" {
  vpc_id            = aws_vpc.main.id
  cidr_block        = var.prv_subnet1_cidr
  availability_zone = var.az1

  tags = {
    Name = "${var.env}-private1"
  }
}

resource "aws_subnet" "prv-subnet2" {
  vpc_id            = aws_vpc.main.id
  cidr_block        = var.prv_subnet2_cidr
  availability_zone = var.az2

  tags = {
    Name = "${var.env}-private2"
  }
}
