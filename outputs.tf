output "adresses" {
  description = "Adresses des machines web"

  value = {
    (opennebula_virtual_machine.web.name) = opennebula_virtual_machine.web.ip
  }
}

output "inventaire" {
  description = "Ansible hosts"

  value = join("\n", [
    "[web]",
    "${opennebula_virtual_machine.web.name} ansible_host=${opennebula_virtual_machine.web.ip}"
  ])
}
