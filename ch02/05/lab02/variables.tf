variable "instance_type" {
  type    = string
  default = "t3.small"

  validation {
    condition     = contains(["t3.micro", "t3.small"], var.instance_type)
    error_message = "isntance type is only [t3.micro] or [t3.small]"
  }
}

variable "service_port" {
  type    = number
  default = 80

  validation {
    condition     = 0 < var.service_port && var.service_port < 65535
    error_message = "port is only [0] ~ [65535]"
  }
}

variable "cidr_blocks" {
  type    = list(string)
  default = ["127.0.0.1/32"]

  validation {
    condition     = length(var.cidr_blocks) > 0
    error_message = "cidr blcoks is only least one cidr "
  }
}