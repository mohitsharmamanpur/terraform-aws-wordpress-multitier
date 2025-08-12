resource "aws_instance" "WordpressOS" {
  ami                    = "ami-0144277607031eca2" # Amazon Linux 2 older version
  instance_type          = "t2.micro"
  key_name               = "aws_tf_key_tranning"
  vpc_security_group_ids = [aws_security_group.lwSGWordPress.id]
  subnet_id              = aws_subnet.lw_public_subnet_1a.id

  tags = {
    Name = "Linuxworld wordpress site"
  }
}

resource "null_resource" "nullremote1" {

  provisioner "remote-exec" {
    inline = [
      "sudo yum update -y",
      "sudo yum install -y httpd git wget tar",
      "sudo amazon-linux-extras enable mariadb10.5 php8.2",
      "sudo yum clean metadata",
      "sudo yum install -y mariadb105-server php8.2 php8.2-mysqlnd",
      # Remove default Apache files completely
      "sudo rm -rf /var/www/html/*",
      # Download latest WordPress
      "wget https://wordpress.org/latest.tar.gz -P /tmp",
      "tar -xzf /tmp/latest.tar.gz -C /tmp",
      "sudo cp -r /tmp/wordpress/* /var/www/html/",
      "sudo chown -R apache:apache /var/www/html/",
      "sudo systemctl enable httpd",
      "sudo systemctl restart httpd"
    ]
  }

  connection {
    type        = "ssh"
    user        = "ec2-user"
    private_key = file("C:/Users/Lenovo/Downloads/aws_tf_key_tranning.pem")
    host        = aws_instance.WordpressOS.public_ip
  }

  triggers = {
    always_run = timestamp()
  }
}
