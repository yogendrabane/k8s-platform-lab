resource "random_pet" "suffix" {
  length = 2
}

locals {
  prefix        = "week02"
  resource_name = "${local.prefix}-container"
}

resource "docker_image" "web" {
  name         = "nginx:1.27-alpine"
  keep_locally = true
}

resource "docker_container" "web" {
  for_each = var.external_port

  name  = "${local.prefix}-${each.key}"
  image = docker_image.web.image_id

  ports {
    internal = 80
    external = each.value
  }
}