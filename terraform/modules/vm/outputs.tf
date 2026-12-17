output "vm_id" {
  description = "Идентификатор виртуальной машины."
  value       = proxmox_virtual_environment_vm.student_vm.vm_id
}

output "vm_name" {
  description = "Имя виртуальной машины."
  value       = proxmox_virtual_environment_vm.student_vm.name
}