variable "vault_proxmox_kv_path" {
  description = "Путь к секрету Proxmox в Vault KV v2."
  type        = string
  default     = "cloud-contour/data/proxmox"

  validation {
    condition = (
      length(split("/data/", var.vault_proxmox_kv_path)) == 2 &&
      can(regex("^.+/data/.+$", var.vault_proxmox_kv_path))
    )
    error_message = "Путь должен иметь формат mount/data/name."
  }
}

ephemeral "vault_kv_secret_v2" "proxmox" {
  mount = split("/data/", var.vault_proxmox_kv_path)[0]
  name  = split("/data/", var.vault_proxmox_kv_path)[1]
}