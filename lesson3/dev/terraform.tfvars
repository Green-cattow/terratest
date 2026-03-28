vm_settings = {
  Application-Dev = {
  },
  DB-Dev = {
  }
} 

vm_networks = {
  net_name = "network_dev"
  subnet_name = "subnet_dev"
}

vm_users = {
  spinchuk = {
    ssh_authorized_key  = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIKr1Rr0zrwhEzfx/mE4NUh+QhIQCTyBn3sugQsESL9or"
    group               = "testo"
  },

  testo = {
    ssh_authorized_key  = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIKr1Rr0zrwhEzfx/mE4NUh+QhIQCTyBn3sugQsESL9or"
    group               = "testo"
  },
}
