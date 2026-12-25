variable "network_interfaces" {
  type = any
}

variable "nsg_ids" {
  type = map(string)
}

variable "subnet_ids" {
  type = map(string)
}

variable "public_ip_ids" {
  type = map(string)
}