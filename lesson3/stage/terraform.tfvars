vm_settings = {
  Application-Stage = {
  },
  DB-Stage = {
  }
} 

vm_networks = {
  net_name = "network_stage"
  subnet_name = "subnet_stage"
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
