terraform {
  required_providers {
    local = {
      source = "hashicorp/local"
    }
  }
}

variable "name" {
  type    = string
  default = "default-name"
}

variable "secret_value" {
  type      = string
  default   = "none"
  sensitive = true
}

resource "local_file" "flags_qa" {
  filename = "${path.module}/flags-qa.txt"
  content  = "name=${var.name}"
}

output "name" {
  value = var.name
}
