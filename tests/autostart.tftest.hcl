mock_provider "libvirt" {}

variables {
  nodes = ["n1", "n2"]
}

run "every_network_starts_with_its_host" {
  command = apply

  assert {
    condition     = length(libvirt_network.network) == 2 && alltrue([for n in libvirt_network.network : n.autostart == true])
    error_message = "libvirt does not start a VM with the host while the VM's network is down"
  }
}
