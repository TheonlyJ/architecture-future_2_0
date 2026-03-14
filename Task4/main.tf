data "yandex_compute_image" "os" {
  family = var.image_family
}

resource "yandex_compute_instance" "vm-1" {
  name = "terraform-vm"

  resources {
    cores  = var.cores
    memory = var.memory
  }

  boot_disk {
    initialize_params {
      image_id = data.yandex_compute_image.os.id
      size     = var.disk_size
    }
  }

  network_interface {
    subnet_id = yandex_vpc_subnet.subnet-1.id
    nat       = true
  }

  metadata = {
    ssh-keys = "${var.ssh_key_prefix}:${var.ssh_public_key}"
  }
}

resource "yandex_vpc_network" "network-1" {
  name = "terraform-network"
}

resource "yandex_vpc_subnet" "subnet-1" {
  name           = "terraform-subnet"
  zone           = var.zone
  network_id     = yandex_vpc_network.network-1.id
  v4_cidr_blocks = var.subnet
}