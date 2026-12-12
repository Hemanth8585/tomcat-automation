variable "app_name" {
  type    = string
  default = "tomcat-lab"
}

output "application_name" {
  value = var.app_name
}
