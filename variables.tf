variable "db_password" {
  type      = string
  sensitive = true
}

variable "keypair" {
  type    = string
  default = "my-keypair"
}

variable "instance_type" {
  default = "t3.micro"
}
