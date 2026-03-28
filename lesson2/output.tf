output "ip-addr" {
  description = "ip of the vm"
  value       = yandex_compute_instance.my_first_VM.network_interface.0.nat_ip_address
  }