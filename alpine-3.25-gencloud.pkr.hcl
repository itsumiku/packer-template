# Alpine Linux 3.25 Packer template based on official Alpine Cloud Images

source "qemu" "alpine_3_25_gencloud_x86_64" {
  iso_url            = local.alpine_3_25_cloudimg_url_x86_64
  iso_checksum       = local.alpine_3_25_cloudimg_checksum_x86_64
  disk_image         = true
  cd_label           = "cidata"
  cd_content         = local.alpine_cloudimg_seed
  shutdown_command   = var.alpine_shutdown_command
  ssh_username       = var.gencloud_ssh_username
  ssh_password       = var.gencloud_ssh_password
  ssh_timeout        = var.ssh_timeout
  accelerator        = "kvm"
  disk_interface     = "virtio-scsi"
  disk_size          = var.gencloud_disk_size
  disk_cache         = "unsafe"
  disk_discard       = "unmap"
  disk_detect_zeroes = "unmap"
  disk_compression   = true
  format             = "qcow2"
  headless           = var.headless
  machine_type       = "q35"
  memory             = var.memory_x86_64
  net_device         = "virtio-net"
  qemu_binary        = var.qemu_binary
  vm_name            = "Alpine-3.25-GenericCloud-${formatdate("YYYYMMDD", timestamp())}.x86_64.qcow2"
  cpu_model          = "host"
  cpus               = var.cpus
  # Alpine UEFI images are not Secure Boot signed; use non-enrolled OVMF VARS
  # (the default OVMF_VARS_4M.fd has Secure Boot disabled).
  efi_boot           = true
  efi_firmware_code  = var.ovmf_code
  efi_firmware_vars  = var.ovmf_vars
  efi_drop_efivars   = true
}

source "qemu" "alpine_3_25_gencloud_aarch64" {
  iso_url            = local.alpine_3_25_cloudimg_url_aarch64
  iso_checksum       = local.alpine_3_25_cloudimg_checksum_aarch64
  disk_image         = true
  cd_label           = "cidata"
  cd_content         = local.alpine_cloudimg_seed
  shutdown_command   = var.alpine_shutdown_command
  ssh_username       = var.gencloud_ssh_username
  ssh_password       = var.gencloud_ssh_password
  ssh_timeout        = var.ssh_timeout
  accelerator        = var.aarch64_accelerator
  firmware           = var.aavmf_code
  use_pflash         = false
  disk_interface     = "virtio-scsi"
  disk_size          = var.gencloud_disk_size
  disk_cache         = "unsafe"
  disk_discard       = "unmap"
  disk_detect_zeroes = "unmap"
  disk_compression   = true
  format             = "qcow2"
  headless           = var.headless
  machine_type       = "virt,gic-version=max"
  memory             = var.memory_aarch64
  net_device         = "virtio-net"
  qemu_binary        = var.qemu_binary
  vm_name            = "Alpine-3.25-GenericCloud-${formatdate("YYYYMMDD", timestamp())}.aarch64.qcow2"
  cpu_model          = var.aarch64_cpu_model
  cpus               = var.cpus
  qemuargs = concat(
    [["-boot", "strict=on"], ["-monitor", "none"]],
    var.aarch64_console_log != "" ? [["-chardev", "vc,id=serial0,logfile=${var.aarch64_console_log}"], ["-serial", "chardev:serial0"]] : [],
  )
}

build {
  sources = [
    "source.qemu.alpine_3_25_gencloud_x86_64",
    "source.qemu.alpine_3_25_gencloud_aarch64",
  ]

  provisioner "shell" {
    inline = [
      "apk update",
      "apk add --no-cache python3 openssh-client",
    ]
  }

  provisioner "ansible" {
    galaxy_file          = "./ansible/requirements.yml"
    galaxy_force_install = true
    collections_path     = "./ansible/collections"
    roles_path           = "./ansible/roles"
    playbook_file        = "./ansible/gencloud.yml"
    ansible_env_vars = [
      "ANSIBLE_PIPELINING=True",
      "ANSIBLE_REMOTE_TEMP=/tmp",
      "ANSIBLE_SSH_TRANSFER_METHOD=scp",
      "ANSIBLE_SCP_EXTRA_ARGS=-O",
      "PATH=${local.ansible_path}",
    ]
  }
}
