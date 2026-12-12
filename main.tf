data "azurerm_resource_group" "this" {
  name = var.resource_group_name
}

module "netapp_account" {
  source   = "Azure/avm-res-netapp-netappaccount/azurerm"
  version  = "0.3.0"
  for_each = var.netapp_accounts

  name                              = local.netapp_accounts_names[each.key]
  location                          = var.location
  resource_group_name               = var.resource_group_name
  tags                              = local.netapp_accounts_tags[each.key]
  enable_telemetry                  = coalesce(each.value.enable_telemetry, var.enable_telemetry)
  role_assignments                  = each.value.role_assignments
  active_directories                = each.value.active_directories
  capacity_pools                    = each.value.capacity_pools
  subscription_id                   = each.value.subscription_id
  volumes                           = each.value.volumes
  managed_identities                = each.value.managed_identities
  backup_policies                   = each.value.backup_policies
  customer_managed_key              = each.value.customer_managed_key
  inherit_tags_from_parent_resource = each.value.inherit_tags_from_parent_resource
  lock                              = each.value.lock
  snapshot_policies                 = each.value.snapshot_policies
  backup_vaults                     = each.value.backup_vaults
}
