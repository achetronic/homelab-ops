data "gitlab_project_variable" "instance_access_compute_40_username" {
  project           = var.GITLAB_VARIABLES_PROJECT_ID
  environment_scope = var.GITLAB_VARIABLES_ENVIRONMENT

  key = "INSTANCE_ACCESS_COMPUTE_40_USERNAME"
}

data "gitlab_project_variable" "instance_access_compute_40_password" {
  project           = var.GITLAB_VARIABLES_PROJECT_ID
  environment_scope = var.GITLAB_VARIABLES_ENVIRONMENT

  key = "INSTANCE_ACCESS_COMPUTE_40_PASSWORD"
}

data "gitlab_project_variable" "instance_access_compute_40_host" {
  project           = var.GITLAB_VARIABLES_PROJECT_ID
  environment_scope = var.GITLAB_VARIABLES_ENVIRONMENT

  key = "INSTANCE_ACCESS_COMPUTE_40_HOST"
}

locals {

  # Globals definition
  globals_compute_40 = {

    # Configuration for SSH connection parameters
    ssh_connection = {
      host     = data.gitlab_project_variable.instance_access_compute_40_host.value
      username = data.gitlab_project_variable.instance_access_compute_40_username.value
      password = data.gitlab_project_variable.instance_access_compute_40_password.value
      mode     = "password"
    }

    # You can define as many urls as needed
    # Expected format: map[string]string
    # Example: {"desired_name" = "https://url/to/image.iso"}
    iso_image_urls = {
      "talos_v1.6.1_metal_amd64"  = "https://github.com/siderolabs/talos/releases/download/v1.6.1/metal-amd64.iso",
      "talos_v1.10.2_metal_amd64" = "https://github.com/siderolabs/talos/releases/download/v1.10.2/metal-amd64.iso"
      "talos_v1.14.7_metal_amd64" = "https://github.com/siderolabs/talos/releases/download/v1.14.7/metal-amd64.iso"
    }
  }


  # Instance basic definition.
  # WARNING: Choose IP a address inside the right subnet
  instances_compute_40 = {

    # Define the masters
    compute-41 = {
      image = "talos_v1.14.7_metal_amd64"

      vcpu   = 4
      memory = 5 * 1024 * 1024 # KiB
      disk   = 20000000000

      networks = [
        {
          interface = "eno1"
          addresses = ["192.168.2.41"]
          mac       = "52:54:00:fe:4b:27"
        }
      ]
    }

    # Define the workers
    compute-42 = {
      image = "talos_v1.14.7_metal_amd64"

      vcpu   = 6
      memory = 25 * 1024 * 1024 # KiB
      disk   = 60000000000      # qemu-img resize /opt/libvirt/vms-volume-pool/compute-42.qcow2 60G

      networks = [
        {
          interface = "eno1"
          addresses = ["192.168.2.42"]
          mac       = "52:54:00:72:90:c5"
        }
      ]
    }

  }
}
