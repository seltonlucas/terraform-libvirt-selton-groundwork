resource "libvirt_pool" "pool" {
  name = "pool-${var.pool}"
  type = "dir"
  path = var.libvirt_disk_path
}

resource "libvirt_network" "network" {
  count  = length(var.nodes)
  name   = "${var.nodes[count.index]}-net"
  mode   = "bridge"
  bridge = "br0"
  # libvirt starts a VM with its host only when the network of the VM starts too.
  autostart = true
  dhcp {
    enabled = true
  }

}

