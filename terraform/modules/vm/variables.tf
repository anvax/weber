variable "name" {
  description = "Имя виртуальной машины."
  type        = string

  validation {
    condition     = can(regex("^[a-z][a-z0-9-]{0,62}$", var.name))
    error_message = "Имя должно содержать латинские строчные буквы, цифры и дефисы."
  }
}

variable "ssh_public_key" {
  description = "Публичный SSH-ключ пользователя ubuntu."
  type        = string

  validation {
    condition = can(regex(
      "^(ssh-ed25519|ssh-rsa|ecdsa-sha2-nistp(256|384|521)) [A-Za-z0-9+/]{40,}={0,2}([ \t]+[^\r\n]*)?$",
      trimspace(var.ssh_public_key)
    ))
    error_message = "Необходимо передать корректный публичный SSH-ключ."
  }
}

variable "cpu" {
  description = "Количество ядер CPU."
  type        = number
  default     = 1

  validation {
    condition     = var.cpu >= 1 && floor(var.cpu) == var.cpu
    error_message = "Количество ядер должно быть положительным целым числом."
  }
}

variable "ram" {
  description = "Объём оперативной памяти в МиБ."
  type        = number
  default     = 1024

  validation {
    condition     = var.ram >= 512 && floor(var.ram) == var.ram
    error_message = "Объём памяти должен быть не меньше 512 МиБ."
  }
}

variable "disk" {
  description = "Размер диска в ГиБ."
  type        = number
  default     = 10

  validation {
    condition     = var.disk >= 10 && floor(var.disk) == var.disk
    error_message = "Размер диска должен быть не меньше 10 ГиБ."
  }
}

variable "node_name" {
  type    = string
  default = "proxmox-lenovo"
}

variable "datastore_id" {
  type    = string
  default = "local-lvm"
}

variable "bridge" {
  type    = string
  default = "vmbr0"
}

variable "image_file_id" {
  description = "Cloud image, загруженный в Proxmox."
  type        = string
  default     = "local:import/noble-server-cloudimg-amd64.qcow2"
}

variable "pool_id" {
  description = "Пул ресурсов Proxmox."
  type        = string
  default     = "students"
}

variable "owner" {
  description = "Логин владельца виртуальной машины."
  type        = string

  validation {
    condition     = can(regex("^[a-z0-9]+$", var.owner))
    error_message = "Логин должен содержать строчные латинские буквы и цифры."
  }
}

variable "purpose" {
  description = "Назначение виртуальной машины."
  type        = string

  validation {
    condition     = length(var.purpose) > 0 && length(var.purpose) <= 50
    error_message = "Назначение должно содержать от 1 до 50 символов."
  }
}

variable "expires" {
  description = "Дата удаления ВМ в формате YYYY-MM-DD."
  type        = string

  validation {
    condition     = can(regex("^\\d{4}-\\d{2}-\\d{2}$", var.expires))
    error_message = "Дата должна иметь формат YYYY-MM-DD."
  }
}