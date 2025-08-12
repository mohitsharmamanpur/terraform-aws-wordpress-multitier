resource "aws_route_table" "LWRoutingTableInternet" {
  vpc_id = aws_vpc.lwvpc.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.lwLG.id
  }

  tags = {
    Name = "LW Routing Table Internet TF"
  }
}