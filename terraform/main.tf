terraform {
  required_providers {
    local = {
      source  = "hashicorp/local"
      version = "~> 2.5"
    }
  }
}

provider "local" {}

locals {
  folders = ["deploy", "configs", "logs"]
}

# Структура папок проєкту: deploy/, configs/, logs/
# Провайдер local не створює порожні папки, тому в кожну кладемо файл .gitkeep
resource "local_file" "folders" {
  for_each = toset(local.folders)
  filename = "${path.module}/${each.value}/.gitkeep"
  content  = ""
}

# app_config.json зі значеннями змінних
resource "local_file" "app_config" {
  filename = "${path.module}/configs/app_config.json"

  content = jsonencode({
    project_name = var.project_name
    version      = var.project_version
    author       = var.author
  })

  depends_on = [local_file.folders]
}
