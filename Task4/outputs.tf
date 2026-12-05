output "internal_ip_address_vm_domain" {
  value = yandex_compute_instance.vm-domain.network_interface.0.ip_address
}

output "internal_ip_address_vm_analytics" {
  value = yandex_compute_instance.vm-analytics.network_interface.0.ip_address
}

output "external_ip_address_vm_domain" {
  value = yandex_compute_instance.vm-domain.network_interface.0.nat_ip_address
}

output "external_ip_address_vm_analytics" {
  value = yandex_compute_instance.vm-analytics.network_interface.0.nat_ip_address
}