resource "aws_subnet" "pub-subnet1" {
  vpc_id            = aws_vpc.main.id
  cidr_block        = var.pub_subnet1_cidr
  availability_zone = var.az1
  tags = {
    Name = "${var.env}-public1"
  }
}

resource "aws_subnet" "pub-subnet2" {
  vpc_id            = aws_vpc.main.id
  cidr_block        = var.pub_subnet2_cidr
  availability_zone = var.az2

  tags = {
    Name = "${var.env}-public2"
  }
}
