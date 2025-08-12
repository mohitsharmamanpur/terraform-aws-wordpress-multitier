resource "aws_vpc" "lwvpc" {
	  cidr_block = var.AWS_VPC_CIDR
	  enable_dns_support = true
	  enable_dns_hostnames = true

	 tags = {
    		Name = "LW VPC TF"
  	}
}