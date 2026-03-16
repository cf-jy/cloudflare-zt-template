output "list_ids" {
  description = "Map of ZT list names to their IDs."
  value = {
    allowed_ip     = cloudflare_zero_trust_list.allowed_ip.id
    allowed_serial = cloudflare_zero_trust_list.allowed_serial.id
  }
}

output "allowed_ip_list_id" {
  description = "ID of the Allowed IP address list."
  value       = cloudflare_zero_trust_list.allowed_ip.id
}

output "allowed_serial_list_id" {
  description = "ID of the Allowed Device Serial list."
  value       = cloudflare_zero_trust_list.allowed_serial.id
}
