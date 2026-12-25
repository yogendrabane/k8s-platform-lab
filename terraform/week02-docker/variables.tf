variable "external_port" {
  type        = map(number)
  description = "Port in Codespace that maps to the nginx"
  default = {
    container1 = 8181
    container2 = 8282
  }
}