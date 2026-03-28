terraform {
  required_providers {
    yandex = {
      source = "yandex-cloud/yandex"
    }
  }
  required_version = ">= 0.13"
}

resource "yandex_vpc_network" "net" {
  folder_id = var.net_folder_id
}

resource "yandex_vpc_subnet" "subnet" {
  v4_cidr_blocks = var.subnet_v4_cidr_block
  network_id     = yandex_vpc_network.net.id
}