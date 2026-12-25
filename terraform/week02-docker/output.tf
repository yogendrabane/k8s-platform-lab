output "container_name" {
  value = {
    for key, container in docker_container.web :
    key => container.name
  }
}

output "url" {
  value = {
    for key, port in var.external_port :
    key => "http://localhost:${port}"
  }
}