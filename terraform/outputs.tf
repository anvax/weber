output "vm_name" {
  description = "Имя виртуальной машины."
  value       = module.hudobinav_devops.vm_name
}

output "vm_id" {
  description = "Идентификатор виртуальной машины в Proxmox."
  value       = module.hudobinav_devops.vm_id
}