# terraform-azure-storage-netappfiles

Org-standard Terraform wrapper for: **Azure NetApp Files accounts**.

Deploys into an existing resource group (passed in via `resource_group_name` / `location`) -- this module does not create the resource group itself. Compose with [terraform-azure-naming](https://github.com/engryinker/terraform-azure-naming) for names and [terraform-azure-tags](https://github.com/engryinker/terraform-azure-tags) for the `tags` input.

## Usage

```hcl
module "storage-netappfiles" {
  source = "git::https://github.com/engryinker/terraform-azure-storage-netappfiles.git?ref=v1.0.0"

  resource_group_name = azurerm_resource_group.this.name
  location            = azurerm_resource_group.this.location
  tags                = module.tags.tags

  netapp_accounts = {
    example = {
      # see Inputs below -- every field upstream supports, see linked AVM module docs for the full schema
    }
  }
}
```

See [`examples/basic`](examples/basic) for a minimal runnable (zero-instance) example.

## Inputs

Beyond the standard `resource_group_name`, `location`, `tags`, `enable_telemetry` module-level variables, each map variable below mirrors its upstream AVM module's inputs 1:1 (fields typed `any` carry complex nested upstream schemas -- see the linked module docs):

### `netapp_accounts` (Azure NetApp Files accounts)

Wraps [Azure/avm-res-netapp-netappaccount/azurerm](https://registry.terraform.io/modules/Azure/avm-res-netapp-netappaccount/azurerm/0.3.0) v0.3.0.

| Field | Type | Required | Notes |
| --- | --- | --- | --- |
| `name` | `string` | yes | Resource name. |
| `role_assignments` | `any` | no |  |
| `active_directories` | `any` | no |  |
| `capacity_pools` | `any` | no |  |
| `subscription_id` | `string` | no |  |
| `volumes` | `any` | no |  |
| `managed_identities` | `any` | no |  |
| `backup_policies` | `any` | no |  |
| `customer_managed_key` | `any` | no |  |
| `inherit_tags_from_parent_resource` | `bool` | no |  |
| `lock` | `any` | no |  |
| `snapshot_policies` | `any` | no |  |
| `backup_vaults` | `any` | no |  |
| `tags` | `map(string)` | no | Overrides the module-level `tags` for this entry only. |
| `enable_telemetry` | `bool` | no | Overrides the module-level `enable_telemetry` for this entry only. |

## Outputs

- `netapp_accounts` -- map (same keys as the input) of every output from each created Azure NetApp Files accounts.
