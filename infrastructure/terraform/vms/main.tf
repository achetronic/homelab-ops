# Create the workload resources in the target host through SSH
#
# The Talos version in compute-* is also declared in
# infrastructure/terraform/talos/kubernetes-01.tf; bump both together.
module "compute-10-virtual-machines" {

  source = "../modules/talos-vms"

  # Global configuration
  globals = local.globals_compute_10

  # Configuration related to VMs directly
  instances = local.instances_compute_10
}

module "compute-20-virtual-machines" {

  source = "../modules/talos-vms"

  # Global configuration
  globals = local.globals_compute_20

  # Configuration related to VMs directly
  instances = local.instances_compute_20
}

module "compute-30-virtual-machines" {

  source = "../modules/talos-vms"

  # Global configuration
  globals = local.globals_compute_30

  # Configuration related to VMs directly
  instances = local.instances_compute_30
}

module "compute-40-virtual-machines" {

  source = "../modules/talos-vms"

  # Global configuration
  globals = local.globals_compute_40

  # Configuration related to VMs directly
  instances = local.instances_compute_40
}
