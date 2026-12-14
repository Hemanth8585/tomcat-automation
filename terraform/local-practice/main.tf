terraform {
  required_providers {
    local = {
      source  = "hashicorp/local"
      version = "~> 2.9"
    }
  }
}

variable "app_name" {
  type    = string
  default = "tomcat-lab"
}

resource "local_file" "app_info" {
  filename        = "${path.module}/app-info.txt"
  content         = "Application: ${var.app_name}\n"
  file_permission = "0644"
}

output "application_name" {
  value = var.app_name
}







