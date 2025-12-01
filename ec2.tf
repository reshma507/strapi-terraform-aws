resource "aws_instance" "strapi" {
  ami                    = "ami-0e86e20dae9224db8" # Ubuntu 22.04 (ap-south-1)
  instance_type          = var.instance_type
  key_name               = var.keypair
  security_groups        = [aws_security_group.strapi_sg.name]
  user_data              = file("user-data.sh")

  tags = {
    Name = "Strapi-Server"
  }
}
