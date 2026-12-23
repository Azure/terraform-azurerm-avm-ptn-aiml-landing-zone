locals {
  jump_vm_key_vault_resource_id = var.jumpvm_definition.key_vault_resource_id != null ? var.jumpvm_definition.key_vault_resource_id : try(module.avm_res_keyvault_vault[0].resource_id, null)
  jump_vm_name                  = try(var.jumpvm_definition.name, null) != null ? var.jumpvm_definition.name : (var.name_prefix != null ? "${var.name_prefix}-jump" : "ai-alz-jumpvm")
}
