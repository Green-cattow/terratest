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

resource "yandex_vpc_network" "my_net" {
  name = "my_first_net"
}

resource "yandex_vpc_subnet" "my_subnet" {
  v4_cidr_blocks = ["10.2.0.0/24"]
  zone           = "ru-central1-a"
  network_id     = yandex_vpc_network.my_net.id
}

resource "yandex_compute_instance" "my_first_VM" {
  
  resources {
    cores  = 2
    memory = 2
  }

  boot_disk {
    initialize_params {
        image_id  = data.yandex_compute_image.default-ubuntu24.id
        size      = "10"
    } 
  }

  network_interface {
    subnet_id = yandex_vpc_subnet.my_subnet.id
    nat       = true
  }

  metadata = {
    user-data = templatefile("${path.module}/templates/cloud_config.yaml.tftpl", { vm_users = var.vm_users, hostname = var.cloud_config.vm_hostname, domain = var.cloud_config.vm_domain })
  }
}