terraform {
  required_providers {
    proxmox = {
      source = "bpg/proxmox"
    }
  }
}

resource "proxmox_virtual_environment_vm" "student_vm" {
  name        = var.name
  node_name   = var.node_name
  pool_id     = var.pool_id
  description = "Владелец: ${var.owner}. Назначение: ${var.purpose}. Удалить: ${var.expires}"

  tags = [
    "owner-${var.owner}",
    "expires-${var.expires}"
  ]

  agent {
    enabled = false
  }

  initialization {
    datastore_id = var.datastore_id

    ip_config {
      ipv4 {
        address = "dhcp"
      }
    }

    user_account {
      username = "ubuntu"
      keys     = [trimspace(var.ssh_public_key)]
    }
  }

  cpu {
    cores = var.cpu
  }

  memory {
    dedicated = var.ram
  }

  disk {
    datastore_id = var.datastore_id
    interface    = "scsi0"
    size         = var.disk
    import_from  = var.image_file_id
  }

  network_device {
    bridge = var.bridge
  }

  operating_system {
    type = "l26"
  }
}