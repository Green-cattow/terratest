variable "vm_cores" {
  type = string
}

variable "vm_memory" {
  type = string
}

variable "vm_size" {
  type = string
}

variable "vm_hostname" {
  type = string
}

variable "vm_domain" {
  type = string
}

variable "folder_id" {
  type = string
}

variable "vm_users" {
  type = map(object({
    ssh_authorized_key = string
    group              = string
  }))
  description = "this is for adding users to vm"
}

variable "vm_net" {
  type = string
}

variable "vm_disk" {
  type = string
}