terraform {
  required_providers {
    yandex = {
      source = "yandex-cloud/yandex"
    }
  }
  required_version = ">= 0.13"
}

provider "yandex" {
  zone = "ru-central1-a"
}

data "yandex_compute_image" "default-ubuntu24" {
  family = "ubuntu-2404-lts-oslogin"
}

module "network" {
  source = "../modules/network"

  net_folder_id         = var.folder_id
  net_name              = var.vm_networks.net_name
  subnet_name           = var.vm_networks.subnet_name
  subnet_v4_cidr_block  = var.vm_networks.subnet_v4_cidr_block
}

module "vm" {
  source      = "../modules/vm"

  for_each    = var.vm_settings

  folder_id   = var.folder_id
  vm_hostname = each.key
  vm_cores    = each.value.vm_cores
  vm_memory   = each.value.vm_memory
  vm_size     = each.value.vm_size
  vm_domain   = each.value.vm_domain
  vm_users    = var.vm_users
  vm_net      = module.network.subnet_id
  vm_disk     = data.yandex_compute_image.default-ubuntu24.id
}