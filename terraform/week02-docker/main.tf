resource "random_pet" "suffix" {
  length = 2
}

resource "docker_image" "web" {
  name         = "nginx:1.27-alpine"
  keep_locally = true
}

resource "docker_container" "web" {
  name  = "web-${random_pet.suffix.id}"
  image = docker_image.web.image_id

  ports {
    internal = 80
    external = var.external_port
  }
}