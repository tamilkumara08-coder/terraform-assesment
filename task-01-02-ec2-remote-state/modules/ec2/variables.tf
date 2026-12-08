variable "instances" {
  type = map(object({
    ami_id        = string
    instance_type = string
    volume_type   = string
    volume_size   = number
    key_name      = string
  }))
}
