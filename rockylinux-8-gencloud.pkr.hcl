# Rocky Linux 8 Packer template for Cloud-init included and OpenStack compatible Generic Cloud images

source "qemu" "rockylinux-8-gencloud-x86_64" {
  iso_url            = local.iso_url_rocky_8_x86_64
  iso_checksum       = local.iso_checksum_rocky_8_x86_64
  http_directory     = var.http_directory
  shutdown_command   = var.root_shutdown_command
  ssh_username       = var.gencloud_ssh_username
  ssh_password       = var.gencloud_ssh_password
  ssh_timeout        = var.ssh_timeout
  boot_command       = local.gencloud_boot_command_rocky_8_x86_64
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
  vm_name            = "Rocky-8-GenericCloud-${formatdate("YYYYMMDD", timestamp())}.x86_64.qcow2"
  cpu_model          = "host"
  cpus               = var.cpus
  efi_boot           = true
  efi_firmware_code  = var.ovmf_code
  efi_firmware_vars  = var.ovmf_vars
  efi_drop_efivars   = true
}

source "qemu" "rockylinux-8-gencloud-aarch64" {
  iso_url            = local.iso_url_rocky_8_aarch64
  iso_checksum       = local.iso_checksum_rocky_8_aarch64
  http_directory     = var.http_directory
  shutdown_command   = var.root_shutdown_command
  ssh_username       = var.gencloud_ssh_username
  ssh_password       = var.gencloud_ssh_password
  ssh_timeout        = var.ssh_timeout
  boot_command       = local.aarch64_gencloud_boot_command_rocky_8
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
  vm_name            = "Rocky-8-GenericCloud-${formatdate("YYYYMMDD", timestamp())}.aarch64.qcow2"
  cpu_model          = var.aarch64_cpu_model
  cpus               = var.cpus
  qemuargs = concat(
    [["-boot", "strict=on"], ["-monitor", "none"]],
    # Tee the serial port into a log file instead of redirecting it: on the
    # virt machine the firmware and GRUB console IS the serial port, shown
    # on QEMU's VNC text console, and Packer types the boot command into it.
    # "-serial file:" would take that input away (GRUB would never see the
    # keys and boot its default media-check entry).
    var.aarch64_console_log != "" ? [["-chardev", "vc,id=serial0,logfile=${var.aarch64_console_log}"], ["-serial", "chardev:serial0"]] : [],
  )
}

build {
  sources = [
    "source.qemu.rockylinux-8-gencloud-x86_64",
    "source.qemu.rockylinux-8-gencloud-aarch64",
  ]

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
      "PATH=/tmp/ansible-venv/bin:/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin",
    ]
    extra_arguments = [
      "--extra-vars",
      "is_unified_boot=true efi_dir=rocky",
    ]
    only = ["qemu.rockylinux-8-gencloud-x86_64"]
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
      "PATH=/tmp/ansible-venv/bin:/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin",
    ]
    extra_arguments = [
      "--extra-vars",
      "efi_dir=rocky",
    ]
    only = ["qemu.rockylinux-8-gencloud-aarch64"]
  }
}
