resource "aws_db_subnet_group" "wordpressrdssubnetgroup" {
  name       = "wprdssubnetgroup"

  subnet_ids = [
    aws_subnet.lw_private_subnet_1a.id,
    aws_subnet.lw_private_subnet_1b.id
  ]

  tags = {
    Name = "LW WordPress RDS DB subnet group"
  }
}
