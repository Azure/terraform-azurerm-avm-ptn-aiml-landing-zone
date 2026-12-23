variable "jumpvm_definition" {
  type = object({
    deploy                = optional(bool, true)
    name                  = optional(string)
    sku                   = optional(string, "Standard_B2s")
    key_vault_resource_id = optional(string)
    tags                  = optional(map(string))
    enable_telemetry      = optional(bool, true)
  })
  default     = {}
  description = <<DESCRIPTION
Configuration object for the Jump VM to be created for managing the implementation services.

- `deploy` - (Optional) Whether to deploy the Jump VM. Default is true.
- `name` - (Optional) The name of the Jump VM. If not provided, a name will be generated.
- `sku` - (Optional) The VM size/SKU for the Jump VM. Default is "Standard_B2s".
- `key_vault_resource_id` - (Optional) The resource ID of an existing Key Vault in which to store the generated Jump VM admin credentials. The deploying identity must be able to write secrets to this vault. If not provided, the credentials are stored in the Gen AI Key Vault when `genai_key_vault_definition.deploy` is true; otherwise they are not stored in a Key Vault.
- `tags` - (Optional) Map of tags to assign to the Jump VM.
- `enable_telemetry` - (Optional) Whether telemetry is enabled for the Jump VM module. Default is true.
DESCRIPTION

  validation {
    condition     = var.jumpvm_definition.key_vault_resource_id == null || can(provider::azapi::parse_resource_id("Microsoft.KeyVault/vaults", var.jumpvm_definition.key_vault_resource_id))
    error_message = "jumpvm_definition.key_vault_resource_id must be a valid Key Vault resource ID."
  }
}
