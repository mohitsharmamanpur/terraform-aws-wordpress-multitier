resource "aws_internet_gateway" "lwLG" {
  vpc_id = aws_vpc.lwvpc.id

  tags = {
    Name = "LW Internet Gateway TF"
  }
}