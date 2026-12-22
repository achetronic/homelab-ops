# REMEMBER: execute 'resolvectl flush-caches' after modifying CNAME registries to flush DNS cache

#######################################
## Firewall machines DNS registries
#######################################
resource "opnsense_unbound_host_override" "router_01" {
  enabled     = true
  description = "Router @ OPNsense"

  hostname = "router-01"
  domain   = "internal.place"
  server   = "192.168.2.1"
}

#######################################
## Compute machines DNS registries
#######################################
# Resources related to Compute 10 (this is an hypervisor)
resource "opnsense_unbound_host_override" "metal_compute_10" {
  enabled     = true
  description = "Metal @ Compute 10"

  hostname = "compute-10"
  domain   = "internal.place"
  server   = "192.168.2.10"
}

resource "opnsense_unbound_host_override" "vm_01_compute_10" {
  enabled     = true
  description = "VM 01 @ Compute 10"

  hostname = "compute-11"
  domain   = "internal.place"
  server   = "192.168.2.11"
}

resource "opnsense_unbound_host_override" "vm_03_compute_10" {
  enabled     = true
  description = "VM 03 @ Compute 10"

  hostname = "compute-13"
  domain   = "internal.place"
  server   = "192.168.2.13"
}

# Resources related to Compute 20 (this is an hypervisor)
resource "opnsense_unbound_host_override" "metal_compute_20" {
  enabled     = true
  description = "Metal @ Compute 20"

  hostname = "compute-20"
  domain   = "internal.place"
  server   = "192.168.2.20"
}

resource "opnsense_unbound_host_override" "vm_01_compute_20" {
  enabled     = true
  description = "VM 01 @ Compute 20"

  hostname = "compute-21"
  domain   = "internal.place"
  server   = "192.168.2.21"
}

resource "opnsense_unbound_host_override" "vm_02_compute_20" {
  enabled     = true
  description = "VM 02 @ Compute 20"

  hostname = "compute-22"
  domain   = "internal.place"
  server   = "192.168.2.22"
}

# Resources related to Compute 30 (this is an hypervisor)
resource "opnsense_unbound_host_override" "metal_compute_30" {
  enabled     = true
  description = "Metal @ Compute 30"

  hostname = "compute-30"
  domain   = "internal.place"
  server   = "192.168.2.30"
}

resource "opnsense_unbound_host_override" "vm_01_compute_30" {
  enabled     = true
  description = "VM 01 @ Compute 30"

  hostname = "compute-31"
  domain   = "internal.place"
  server   = "192.168.2.31"
}

resource "opnsense_unbound_host_override" "vm_02_compute_30" {
  enabled     = true
  description = "VM 02 @ Compute 30"

  hostname = "compute-32"
  domain   = "internal.place"
  server   = "192.168.2.32"
}

# Resources related to Compute 40 (this is an hypervisor)
resource "opnsense_unbound_host_override" "metal_compute_40" {
  enabled     = true
  description = "Metal @ Compute 40"

  hostname = "compute-40"
  domain   = "internal.place"
  server   = "192.168.2.40"
}

resource "opnsense_unbound_host_override" "vm_01_compute_40" {
  enabled     = true
  description = "VM 01 @ Compute 40"

  hostname = "compute-41"
  domain   = "internal.place"
  server   = "192.168.2.41"
}

resource "opnsense_unbound_host_override" "vm_02_compute_40" {
  enabled     = true
  description = "VM 02 @ Compute 40"

  hostname = "compute-42"
  domain   = "internal.place"
  server   = "192.168.2.42"
}

#######################################
## Storage machines DNS registries
#######################################
resource "opnsense_unbound_host_override" "storage_01" {
  enabled     = true
  description = "Storage @ TrueNAS 01"

  hostname = "storage-01"
  domain   = "internal.place"
  server   = "192.168.2.51"
}

#######################################
## Applications DNS registries
#######################################

# Balance the requests between Kubernetes 01 master servers
resource "opnsense_unbound_host_alias" "kubernetes_01_masters_balance_11" {
  override = opnsense_unbound_host_override.vm_01_compute_10.id

  enabled  = true
  hostname = "kubernetes-01"
  domain   = "internal.place"
}

resource "opnsense_unbound_host_alias" "kubernetes_01_masters_balance_31" {
  override = opnsense_unbound_host_override.vm_01_compute_30.id

  enabled  = true
  hostname = "kubernetes-01"
  domain   = "internal.place"
}

resource "opnsense_unbound_host_alias" "kubernetes_01_masters_balance_41" {
  override = opnsense_unbound_host_override.vm_01_compute_40.id

  enabled  = true
  hostname = "kubernetes-01"
  domain   = "internal.place"
}

# TODO
resource "opnsense_unbound_host_override" "kubernetes_ingress_lb" {
  enabled     = true
  description = "Point all the tools to Kubernetes ingress controller's LB"

  hostname = "*"
  domain   = "tools.internal.place"
  server   = "192.168.2.60"
}
