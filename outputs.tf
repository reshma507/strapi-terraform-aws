output "strapi_public_ip" {
  value = aws_instance.strapi.public_ip
}

output "api_endpoint" {
  value = "http://${aws_instance.strapi.public_ip}:1337/api"
}

output "rds_endpoint" {
  value = aws_db_instance.strapi_db.address
}
