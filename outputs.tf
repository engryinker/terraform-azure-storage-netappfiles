output "netapp_accounts" {
  description = "Map (same keys as var.netapp_accounts) of every output from each Azure NetApp Files accounts created -- see upstream module docs for the full shape."
  value       = module.netapp_account
}
