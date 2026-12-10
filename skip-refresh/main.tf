terraform {
  required_providers {
    local = {
      source = "hashicorp/local"
    }
  }
}

resource "local_file" "skip_refresh_qa" {
  filename = "${path.module}/skip-refresh-qa.txt"
  content  = "skip refresh qa"
}
