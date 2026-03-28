terraform {
  required_providers {
    yandex = {
      source = "yandex-cloud/yandex"
    }
  }
  required_version = ">= 0.13"
}

resource "yandex_compute_instance" "custom_template_vm" {

  folder_id = var.folder_id
  resources {
    cores  = var.vm_cores
    memory = var.vm_memory
  }

  boot_disk {
    initialize_params {
        image_id  = var.vm_disk
        size      = var.vm_size
    } 
  }

  network_interface {
    subnet_id = var.vm_net
    nat       = true
  }

  metadata = {
    user-data = templatefile("${path.module}/templates/cloud_config.yaml.tftpl", { vm_users = var.vm_users, hostname = var.vm_hostname, domain = var.vm_domain })
  }
}