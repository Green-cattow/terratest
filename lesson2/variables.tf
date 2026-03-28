variable "cloud_config" {
  type = object({
    vm_hostname    = string
    vm_domain      = string
  })
  description = "this is for naming vm"
}

variable "vm_users" {
  type = map(object({
    ssh_authorized_key = string
    group              = string
  }))
  description = "this is for adding users to vm"
}