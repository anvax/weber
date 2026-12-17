terraform {
  required_version = ">= 1.10.0"

  required_providers {
    proxmox = {
      source  = "bpg/proxmox"
      version = "0.116.0"
    }

    vault = {
      source  = "hashicorp/vault"
      version = "5.13.0"
    }
  }
}

provider "vault" {
  skip_child_token = true
}

provider "proxmox" {
  insecure  = true
  api_token = ephemeral.vault_kv_secret_v2.proxmox.data["token"]
}