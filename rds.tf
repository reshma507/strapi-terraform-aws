resource "aws_db_instance" "strapi_db" {
  allocated_storage    = 20
  engine               = "postgres"
  engine_version       = "14.7"
  instance_class       = "db.t3.micro"
  name                 = "strapidb"
  username             = "strapi"
  password             = var.db_password
  skip_final_snapshot  = true
  publicly_accessible  = true
}
