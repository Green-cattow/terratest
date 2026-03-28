variable "vm_settings" {
  type = map(object({
    vm_hostname   = optional(string, "just-vm")
    vm_domain     = optional(string, "mydomai.loc")
    vm_cores      = optional(string, 2)
    vm_memory     = optional(string, 2)
    vm_size       = optional(string, 10)
  }))
  description = "this is for creating vm"
}

variable "folder_id" {
  type = string
  default = "b1gsdr44p2ucskae6qj9"
}

variable "vm_users" {
  type = map(object({
    ssh_authorized_key = string
    group              = string
  }))
  description = "this is for adding users to vm"
}

variable "vm_networks" {
  type = object({
    net_folder_id         = optional(string, "b1gsdr44p2ucskae6qj9")
    net_name              = optional(string, "my_net")
    subnet_name           = optional(string, "my_subnet")
    subnet_v4_cidr_block  = optional(list(string), ["10.2.0.0/24"])
  })
  
}