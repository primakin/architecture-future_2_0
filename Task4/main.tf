terraform {
  required_providers {
    yandex = {
      source  = "yandex-cloud/yandex"
      version = ">= 0.96.0"
    }
  }
  required_version = ">= 0.13"
}

provider "yandex" {
  zone = "ru-central1-a"
}

# ---------- Диски ----------
resource "yandex_compute_disk" "boot-disk-domain" {
  name     = "boot-disk-domain"
  type     = "network-hdd"
  zone     = var.domain_zone
  size     = "10"
  image_id = var.vm_image_id
}

resource "yandex_compute_disk" "boot-disk-analytics" {
  name     = "boot-disk-analytics"
  type     = "network-hdd"
  zone     = var.analytics_zone
  size     = "10"
  image_id = var.vm_image_id
}

# ---------- ВМ ----------
resource "yandex_compute_instance" "vm-domain" {
  name        = "vm-domain"
  platform_id = "standard-v3"
  zone        = var.domain_zone

  resources {
    cores  = 2
    memory = 4
  }

  boot_disk {
    disk_id = yandex_compute_disk.boot-disk-domain.id
  }

  network_interface {
    subnet_id = yandex_vpc_subnet.subnet-1.id
    nat       = true
  }

  metadata = {
    ssh-keys = "ubuntu:${file(var.ssh_key_path)}"
  }
}

resource "yandex_compute_instance" "vm-analytics" {
  name        = "vm-analytics"
  platform_id = "standard-v3"
  zone        = var.analytics_zone

  resources {
    cores  = 2
    memory = 4
  }

  boot_disk {
    disk_id = yandex_compute_disk.boot-disk-analytics.id
  }

  network_interface {
    subnet_id = yandex_vpc_subnet.subnet-2.id
    nat       = true
  }

  metadata = {
    ssh-keys = "ubuntu:${file(var.ssh_key_path)}"
  }
}

# ---------- Сеть и подсети ----------
resource "yandex_vpc_network" "network-1" {
  name = "network1"
}

resource "yandex_vpc_subnet" "subnet-1" {
  name           = "subnet1"
  zone           = var.domain_zone
  network_id     = yandex_vpc_network.network-1.id
  v4_cidr_blocks = ["192.168.10.0/24"]
}

resource "yandex_vpc_subnet" "subnet-2" {
  name           = "subnet2"
  zone           = var.analytics_zone
  network_id     = yandex_vpc_network.network-1.id
  v4_cidr_blocks = ["192.168.20.0/24"]
}
