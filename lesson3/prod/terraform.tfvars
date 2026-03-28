vm_settings = {
  Application-Prod = {
  }
} 

folder_id = "b1gsl6s6kquihlrkjlvv"

vm_networks = {
  net_name      = "network_prod"
  subnet_name   = "subnet_prod"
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
