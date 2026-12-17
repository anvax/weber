module "hudobinav_devops" {
  source = "./modules/vm"

  name    = "hudobinav-devops"
  owner   = "hudobinav"
  purpose = "Учебный проект DevOps"
  expires = "2027-03-01"

  cpu  = 2
  ram  = 2048
  disk = 20

  ssh_public_key = local.ssh_public_keys["hudobinav"]
}

output "hudobinav_devops" {
  value = {
    vm_id   = module.hudobinav_devops.vm_id
    vm_name = module.hudobinav_devops.vm_name
  }
}