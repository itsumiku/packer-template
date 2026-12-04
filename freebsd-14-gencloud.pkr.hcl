# FreeBSD 14 Packer template for nuageinit-enabled Generic Cloud images (5G disk, Unified BIOS+UEFI on x86_64)

source "qemu" "freebsd_14_gencloud_x86_64" {
  iso_url            = local.iso_url_freebsd_14_x86_64
  iso_checksum       = local.iso_checksum_freebsd_14_x86_64
  http_directory     = var.http_directory
  shutdown_command   = var.freebsd_shutdown_command
  ssh_username       = var.gencloud_ssh_username
  ssh_password       = var.gencloud_ssh_password
  ssh_timeout        = var.ssh_timeout
  boot_command       = local.gencloud_boot_command_freebsd_14_x86_64
  boot_wait          = var.boot_wait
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
  vm_name            = "FreeBSD-14-GenericCloud-${formatdate("YYYYMMDD", timestamp())}.x86_64.qcow2"
  cpu_model          = "host"
  cpus               = var.cpus
  # FreeBSD loader.efi is not Secure Boot signed; use non-enrolled OVMF VARS
  # (the default OVMF_VARS_4M.fd has Secure Boot disabled).
  efi_boot           = true
  efi_firmware_code  = var.ovmf_code
  efi_firmware_vars  = var.ovmf_vars
  efi_drop_efivars   = true
}

source "qemu" "freebsd_14_gencloud_aarch64" {
  iso_url            = local.iso_url_freebsd_14_aarch64
  iso_checksum       = local.iso_checksum_freebsd_14_aarch64
  http_directory     = var.http_directory
  shutdown_command   = var.freebsd_shutdown_command
  ssh_username       = var.gencloud_ssh_username
  ssh_password       = var.gencloud_ssh_password
  ssh_timeout        = var.ssh_timeout
  boot_command       = local.gencloud_boot_command_freebsd_14_aarch64
  boot_wait          = var.boot_wait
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
  vm_name            = "FreeBSD-14-GenericCloud-${formatdate("YYYYMMDD", timestamp())}.aarch64.qcow2"
  cpu_model          = var.aarch64_cpu_model
  cpus               = var.cpus
  qemuargs = concat(
    [["-boot", "strict=on"], ["-monitor", "none"]],
    var.aarch64_console_log != "" ? [["-chardev", "vc,id=serial0,logfile=${var.aarch64_console_log}"], ["-serial", "chardev:serial0"]] : [],
  )
}

build {
  sources = [
    "source.qemu.freebsd_14_gencloud_x86_64",
    "source.qemu.freebsd_14_gencloud_aarch64",
  ]

  provisioner "shell" {
    inline = [
      "while pgrep -x pkg >/dev/null 2>&1; do sleep 2; done",
      "env ASSUME_ALWAYS_YES=yes pkg -o LOCK_WAIT=30 -o LOCK_RETRIES=5 bootstrap -f",
      "env ASSUME_ALWAYS_YES=yes pkg -o LOCK_WAIT=30 -o LOCK_RETRIES=5 install -y python3",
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
    extra_arguments = [
      "--extra-vars",
      "ansible_python_interpreter=/usr/local/bin/python3",
    ]
  }
}
