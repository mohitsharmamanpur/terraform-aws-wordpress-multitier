# Public Subnet in ap-south-1a
resource "aws_subnet" "lw_public_subnet_1a" {
  vpc_id                  = aws_vpc.lwvpc.id
  cidr_block              = "10.0.1.0/24"
  availability_zone       = "ap-south-1a"
  map_public_ip_on_launch = true

  tags = {
    Name = "lw public subnet 1a TF"
  }
}

# Public Subnet in ap-south-1b
resource "aws_subnet" "lw_public_subnet_1b" {
  vpc_id                  = aws_vpc.lwvpc.id
  cidr_block              = "10.0.2.0/24"
  availability_zone       = "ap-south-1b"
  map_public_ip_on_launch = true

  tags = {
    Name = "lw public subnet 1b TF"
  }
}

# Public Subnet in ap-south-1c
resource "aws_subnet" "lw_public_subnet_1c" {
  vpc_id                  = aws_vpc.lwvpc.id
  cidr_block              = "10.0.3.0/24"
  availability_zone       = "ap-south-1c"
  map_public_ip_on_launch = true

  tags = {
    Name = "lw public subnet 1c TF"
  }
}

# Private Subnet in ap-south-1a
resource "aws_subnet" "lw_private_subnet_1a" {
  vpc_id                  = aws_vpc.lwvpc.id
  cidr_block              = "10.0.10.0/24"
  availability_zone       = "ap-south-1a"
  map_public_ip_on_launch = false

  tags = {
    Name = "lw private subnet 1a TF"
  }
}

# Private Subnet in ap-south-1b
resource "aws_subnet" "lw_private_subnet_1b" {
  vpc_id                  = aws_vpc.lwvpc.id
  cidr_block              = "10.0.11.0/24"
  availability_zone       = "ap-south-1b"
  map_public_ip_on_launch = false

  tags = {
    Name = "lw private subnet 1b TF"
  }
}

# Private Subnet in ap-south-1c
resource "aws_subnet" "lw_private_subnet_1c" {
  vpc_id                  = aws_vpc.lwvpc.id
  cidr_block              = "10.0.12.0/24"
  availability_zone       = "ap-south-1c"
  map_public_ip_on_launch = false

  tags = {
    Name = "lw private subnet 1c TF"
  }
}
