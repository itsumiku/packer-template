variable "os_ver_8" {
  description = "AlmaLinux OS 8 version"

  type    = string
  default = "8.10"

  validation {
    condition     = can(regex("8.[3-9]$|8.[1-9][0-9]$", var.os_ver_8))
    error_message = "The os_ver_8 value must be one of released or prereleased versions of AlmaLinux OS 8."
  }
}

variable "os_ver_9" {
  description = "AlmaLinux OS 9 version"

  type    = string
  default = "9.9"

  validation {
    condition     = can(regex("9.[0-9]$|9.[1-9][0-9]$", var.os_ver_9))
    error_message = "The os_ver_9 value must be one of released or prereleased versions of AlmaLinux OS 9."
  }
}

variable "os_ver_10" {
  description = "AlmaLinux OS 10 version"

  type    = string
  default = "10.3"

  validation {
    condition     = can(regex("10.[0-9]$|10.[1-9][0-9]$", var.os_ver_10))
    error_message = "The os_ver_10 value must be one of released or prereleased versions of AlmaLinux OS 10."
  }
}

# Rocky Linux versions

variable "os_ver_rocky_8" {
  description = "Rocky Linux 8 version"

  type    = string
  default = "8.10"

  validation {
    condition     = can(regex("8.[3-9]$|8.[1-9][0-9]$", var.os_ver_rocky_8))
    error_message = "The os_ver_rocky_8 value must be one of released or prereleased versions of Rocky Linux 8."
  }
}

variable "os_ver_rocky_9" {
  description = "Rocky Linux 9 version"

  type    = string
  default = "9.9"

  validation {
    condition     = can(regex("9.[0-9]$|9.[1-9][0-9]$", var.os_ver_rocky_9))
    error_message = "The os_ver_rocky_9 value must be one of released or prereleased versions of Rocky Linux 9."
  }
}

variable "os_ver_rocky_10" {
  description = "Rocky Linux 10 version"

  type    = string
  default = "10.3"

  validation {
    condition     = can(regex("10.[0-9]$|10.[1-9][0-9]$", var.os_ver_rocky_10))
    error_message = "The os_ver_rocky_10 value must be one of released or prereleased versions of Rocky Linux 10."
  }
}

# Oracle Linux versions

variable "os_ver_ol_8" {
  description = "Oracle Linux 8 version"

  type    = string
  default = "8.10"

  validation {
    condition     = can(regex("8.[3-9]$|8.[1-9][0-9]$", var.os_ver_ol_8))
    error_message = "The os_ver_ol_8 value must be one of released or prereleased versions of Oracle Linux 8."
  }
}

variable "os_ver_ol_9" {
  description = "Oracle Linux 9 version"

  type    = string
  default = "9.9"

  validation {
    condition     = can(regex("9.[0-9]$|9.[1-9][0-9]$", var.os_ver_ol_9))
    error_message = "The os_ver_ol_9 value must be one of released or prereleased versions of Oracle Linux 9."
  }
}

variable "os_ver_ol_10" {
  description = "Oracle Linux 10 version"

  type    = string
  default = "10.3"

  validation {
    condition     = can(regex("10.[0-9]$|10.[1-9][0-9]$", var.os_ver_ol_10))
    error_message = "The os_ver_ol_10 value must be one of released or prereleased versions of Oracle Linux 10."
  }
}

# CentOS Stream versions

variable "os_ver_centos_stream_9" {
  description = "CentOS Stream 9 version"

  type    = string
  default = "9"
}

variable "os_ver_centos_stream_10" {
  description = "CentOS Stream 10 version"

  type    = string
  default = "10"
}

# Fedora versions

variable "os_ver_fedora_43" {
  description = "Fedora 43 version"

  type    = string
  default = "43"
}

variable "os_ver_fedora_44" {
  description = "Fedora 44 version"

  type    = string
  default = "44"
}

variable "os_ver_fedora_45" {
  description = "Fedora 45 version"

  type    = string
  default = "45"
}

variable "fedora_point_release_43" {
  description = "Fedora 43 point release (e.g. 1.6)"

  type    = string
  default = "1.6"
}

variable "fedora_point_release_44" {
  description = "Fedora 44 point release (e.g. 1.7)"

  type    = string
  default = "1.7"
}

variable "fedora_point_release_45" {
  description = "Fedora 45 point release (e.g. 1.4)"

  type    = string
  default = "1.4"
}

locals {
  os_ver_minor_8 = split(".", var.os_ver_8)[1]
}

locals {
  iso_url_8_x86_64        = "https://repo.almalinux.org/almalinux/${var.os_ver_8}/isos/x86_64/AlmaLinux-${var.os_ver_8}-x86_64-boot.iso"
  iso_checksum_8_x86_64   = "file:https://repo.almalinux.org/almalinux/${var.os_ver_8}/isos/x86_64/CHECKSUM"
  iso_url_8_aarch64       = "https://repo.almalinux.org/almalinux/${var.os_ver_8}/isos/aarch64/AlmaLinux-${var.os_ver_8}-aarch64-boot.iso"
  iso_checksum_8_aarch64  = "file:https://repo.almalinux.org/almalinux/${var.os_ver_8}/isos/aarch64/CHECKSUM"
  iso_url_9_x86_64        = "https://repo.almalinux.org/almalinux/${var.os_ver_9}/isos/x86_64/AlmaLinux-${var.os_ver_9}-x86_64-boot.iso"
  iso_checksum_9_x86_64   = "file:https://repo.almalinux.org/almalinux/${var.os_ver_9}/isos/x86_64/CHECKSUM"
  iso_url_9_aarch64       = "https://repo.almalinux.org/almalinux/${var.os_ver_9}/isos/aarch64/AlmaLinux-${var.os_ver_9}-aarch64-boot.iso"
  iso_checksum_9_aarch64  = "file:https://repo.almalinux.org/almalinux/${var.os_ver_9}/isos/aarch64/CHECKSUM"
  iso_url_10_x86_64       = "https://repo.almalinux.org/almalinux/${var.os_ver_10}/isos/x86_64/AlmaLinux-${var.os_ver_10}-x86_64-boot.iso"
  iso_checksum_10_x86_64  = "file:https://repo.almalinux.org/almalinux/${var.os_ver_10}/isos/x86_64/CHECKSUM"
  iso_url_10_aarch64      = "https://repo.almalinux.org/almalinux/${var.os_ver_10}/isos/aarch64/AlmaLinux-${var.os_ver_10}-aarch64-boot.iso"
  iso_checksum_10_aarch64 = "file:https://repo.almalinux.org/almalinux/${var.os_ver_10}/isos/aarch64/CHECKSUM"

  # Rocky Linux ISO URLs (directory uses major version only, filename uses full version)
  iso_url_rocky_8_x86_64        = "https://dl.rockylinux.org/pub/rocky/8/isos/x86_64/Rocky-${var.os_ver_rocky_8}-x86_64-boot.iso"
  iso_checksum_rocky_8_x86_64   = "file:https://dl.rockylinux.org/pub/rocky/8/isos/x86_64/CHECKSUM"
  iso_url_rocky_8_aarch64       = "https://dl.rockylinux.org/pub/rocky/8/isos/aarch64/Rocky-${var.os_ver_rocky_8}-aarch64-boot.iso"
  iso_checksum_rocky_8_aarch64  = "file:https://dl.rockylinux.org/pub/rocky/8/isos/aarch64/CHECKSUM"
  iso_url_rocky_9_x86_64        = "https://dl.rockylinux.org/pub/rocky/9/isos/x86_64/Rocky-${var.os_ver_rocky_9}-x86_64-boot.iso"
  iso_checksum_rocky_9_x86_64   = "file:https://dl.rockylinux.org/pub/rocky/9/isos/x86_64/CHECKSUM"
  iso_url_rocky_9_aarch64       = "https://dl.rockylinux.org/pub/rocky/9/isos/aarch64/Rocky-${var.os_ver_rocky_9}-aarch64-boot.iso"
  iso_checksum_rocky_9_aarch64  = "file:https://dl.rockylinux.org/pub/rocky/9/isos/aarch64/CHECKSUM"
  iso_url_rocky_10_x86_64       = "https://dl.rockylinux.org/pub/rocky/10/isos/x86_64/Rocky-${var.os_ver_rocky_10}-x86_64-boot.iso"
  iso_checksum_rocky_10_x86_64  = "file:https://dl.rockylinux.org/pub/rocky/10/isos/x86_64/CHECKSUM"
  iso_url_rocky_10_aarch64      = "https://dl.rockylinux.org/pub/rocky/10/isos/aarch64/Rocky-${var.os_ver_rocky_10}-aarch64-boot.iso"
  iso_checksum_rocky_10_aarch64 = "file:https://dl.rockylinux.org/pub/rocky/10/isos/aarch64/CHECKSUM"

  # Rocky Linux 8 minor version
  os_ver_minor_rocky_8 = split(".", var.os_ver_rocky_8)[1]

  # Oracle Linux minor versions
  os_ver_minor_ol_8  = split(".", var.os_ver_ol_8)[1]
  os_ver_minor_ol_9  = split(".", var.os_ver_ol_9)[1]
  os_ver_minor_ol_10 = split(".", var.os_ver_ol_10)[1]

  # Oracle Linux ISO URLs (x86_64 uses RHCK boot.iso; aarch64 ships boot-uek.iso only)
  iso_url_ol_8_x86_64        = "https://yum.oracle.com/ISOS/OracleLinux/OL8/u${local.os_ver_minor_ol_8}/x86_64/OracleLinux-R8-U${local.os_ver_minor_ol_8}-x86_64-boot.iso"
  iso_checksum_ol_8_x86_64   = "file:https://linux.oracle.com/security/gpg/checksum/OracleLinux-R8-U${local.os_ver_minor_ol_8}-Server-x86_64.checksum"
  iso_url_ol_8_aarch64       = "https://yum.oracle.com/ISOS/OracleLinux/OL8/u${local.os_ver_minor_ol_8}/aarch64/OracleLinux-R8-U${local.os_ver_minor_ol_8}-aarch64-boot-uek.iso"
  # Oracle's OL8 aarch64 checksum file omits "-aarch64" in the boot-uek filename
  # (OracleLinux-R8-U10-boot-uek.iso), so parse the SHA-256 dynamically via data "http".
  iso_checksum_ol_8_aarch64  = "sha256:${regex("(?m)^([0-9a-f]{64})\\s+OracleLinux-R8-U${local.os_ver_minor_ol_8}-(?:aarch64-)?boot-uek\\.iso", data.http.ol_8_aarch64.body)[0]}"
  iso_url_ol_9_x86_64        = "https://yum.oracle.com/ISOS/OracleLinux/OL9/u${local.os_ver_minor_ol_9}/x86_64/OracleLinux-R9-U${local.os_ver_minor_ol_9}-x86_64-boot.iso"
  iso_checksum_ol_9_x86_64   = "file:https://linux.oracle.com/security/gpg/checksum/OracleLinux-R9-U${local.os_ver_minor_ol_9}-Server-x86_64.checksum"
  iso_url_ol_9_aarch64       = "https://yum.oracle.com/ISOS/OracleLinux/OL9/u${local.os_ver_minor_ol_9}/aarch64/OracleLinux-R9-U${local.os_ver_minor_ol_9}-aarch64-boot-uek.iso"
  iso_checksum_ol_9_aarch64  = "file:https://linux.oracle.com/security/gpg/checksum/OracleLinux-R9-U${local.os_ver_minor_ol_9}-Server-aarch64.checksum"
  iso_url_ol_10_x86_64       = "https://yum.oracle.com/ISOS/OracleLinux/OL10/u${local.os_ver_minor_ol_10}/x86_64/OracleLinux-R10-U${local.os_ver_minor_ol_10}-x86_64-boot.iso"
  iso_checksum_ol_10_x86_64  = "file:https://linux.oracle.com/security/gpg/checksum/OracleLinux-R10-U${local.os_ver_minor_ol_10}-Server-x86_64.checksum"
  iso_url_ol_10_aarch64      = "https://yum.oracle.com/ISOS/OracleLinux/OL10/u${local.os_ver_minor_ol_10}/aarch64/OracleLinux-R10-U${local.os_ver_minor_ol_10}-aarch64-boot-uek.iso"
  iso_checksum_ol_10_aarch64 = "file:https://linux.oracle.com/security/gpg/checksum/OracleLinux-R10-U${local.os_ver_minor_ol_10}-Server-aarch64.checksum"

  # CentOS Stream ISO URLs (checksums parsed dynamically from SHA256SUM via data "http")
  iso_url_centos_stream_9_x86_64       = "https://mirror.stream.centos.org/9-stream/BaseOS/x86_64/iso/CentOS-Stream-9-latest-x86_64-boot.iso"
  iso_checksum_centos_stream_9_x86_64  = "sha256:${regex("(?m)^SHA256 \\(CentOS-Stream-9-[^)]+-x86_64-boot\\.iso\\) = ([0-9a-f]{64})", data.http.centos_stream_9_x86_64.body)[0]}"
  iso_url_centos_stream_9_aarch64      = "https://mirror.stream.centos.org/9-stream/BaseOS/aarch64/iso/CentOS-Stream-9-latest-aarch64-boot.iso"
  iso_checksum_centos_stream_9_aarch64 = "sha256:${regex("(?m)^SHA256 \\(CentOS-Stream-9-[^)]+-aarch64-boot\\.iso\\) = ([0-9a-f]{64})", data.http.centos_stream_9_aarch64.body)[0]}"

  iso_url_centos_stream_10_x86_64       = "https://mirror.stream.centos.org/10-stream/BaseOS/x86_64/iso/CentOS-Stream-10-latest-x86_64-boot.iso"
  iso_checksum_centos_stream_10_x86_64  = "sha256:${regex("(?m)^SHA256 \\(CentOS-Stream-10-[^)]+-x86_64-boot\\.iso\\) = ([0-9a-f]{64})", data.http.centos_stream_10_x86_64.body)[0]}"
  iso_url_centos_stream_10_aarch64      = "https://mirror.stream.centos.org/10-stream/BaseOS/aarch64/iso/CentOS-Stream-10-latest-aarch64-boot.iso"
  iso_checksum_centos_stream_10_aarch64 = "sha256:${regex("(?m)^SHA256 \\(CentOS-Stream-10-[^)]+-aarch64-boot\\.iso\\) = ([0-9a-f]{64})", data.http.centos_stream_10_aarch64.body)[0]}"

  # Fedora ISO URLs (checksums parsed dynamically from CHECKSUM file via data "http")
  iso_url_fedora_43_x86_64       = "https://dl.fedoraproject.org/pub/fedora/linux/releases/43/Server/x86_64/iso/Fedora-Server-netinst-x86_64-43-${var.fedora_point_release_43}.iso"
  iso_checksum_fedora_43_x86_64  = "sha256:${regex("(?m)^SHA256 \\(Fedora-Server-netinst-x86_64-43-[^)]+\\.iso\\) = ([0-9a-f]{64})", data.http.fedora_43_x86_64.body)[0]}"
  iso_url_fedora_43_aarch64      = "https://dl.fedoraproject.org/pub/fedora/linux/releases/43/Server/aarch64/iso/Fedora-Server-netinst-aarch64-43-${var.fedora_point_release_43}.iso"
  iso_checksum_fedora_43_aarch64 = "sha256:${regex("(?m)^SHA256 \\(Fedora-Server-netinst-aarch64-43-[^)]+\\.iso\\) = ([0-9a-f]{64})", data.http.fedora_43_aarch64.body)[0]}"

  iso_url_fedora_44_x86_64       = "https://dl.fedoraproject.org/pub/fedora/linux/releases/44/Server/x86_64/iso/Fedora-Server-netinst-x86_64-44-${var.fedora_point_release_44}.iso"
  iso_checksum_fedora_44_x86_64  = "sha256:${regex("(?m)^SHA256 \\(Fedora-Server-netinst-x86_64-44-[^)]+\\.iso\\) = ([0-9a-f]{64})", data.http.fedora_44_x86_64.body)[0]}"
  iso_url_fedora_44_aarch64      = "https://dl.fedoraproject.org/pub/fedora/linux/releases/44/Server/aarch64/iso/Fedora-Server-netinst-aarch64-44-${var.fedora_point_release_44}.iso"
  iso_checksum_fedora_44_aarch64 = "sha256:${regex("(?m)^SHA256 \\(Fedora-Server-netinst-aarch64-44-[^)]+\\.iso\\) = ([0-9a-f]{64})", data.http.fedora_44_aarch64.body)[0]}"

  iso_url_fedora_45_x86_64       = "https://dl.fedoraproject.org/pub/fedora/linux/releases/45/Server/x86_64/iso/Fedora-Server-netinst-x86_64-45-${var.fedora_point_release_45}.iso"
  iso_checksum_fedora_45_x86_64  = "sha256:${regex("(?m)^SHA256 \\(Fedora-Server-netinst-x86_64-45-[^)]+\\.iso\\) = ([0-9a-f]{64})", data.http.fedora_45_x86_64.body)[0]}"
  iso_url_fedora_45_aarch64      = "https://dl.fedoraproject.org/pub/fedora/linux/releases/45/Server/aarch64/iso/Fedora-Server-netinst-aarch64-45-${var.fedora_point_release_45}.iso"
  iso_checksum_fedora_45_aarch64 = "sha256:${regex("(?m)^SHA256 \\(Fedora-Server-netinst-aarch64-45-[^)]+\\.iso\\) = ([0-9a-f]{64})", data.http.fedora_45_aarch64.body)[0]}"
}

# Dynamic checksum fetching — data sources evaluated before locals, so locals can reference .body

data "http" "ol_8_aarch64" {
  url = "https://linux.oracle.com/security/gpg/checksum/OracleLinux-R8-U${local.os_ver_minor_ol_8}-Server-aarch64.checksum"
}

data "http" "centos_stream_9_x86_64" {
  url = "https://mirror.stream.centos.org/9-stream/BaseOS/x86_64/iso/SHA256SUM"
}

data "http" "centos_stream_9_aarch64" {
  url = "https://mirror.stream.centos.org/9-stream/BaseOS/aarch64/iso/SHA256SUM"
}

data "http" "centos_stream_10_x86_64" {
  url = "https://mirror.stream.centos.org/10-stream/BaseOS/x86_64/iso/SHA256SUM"
}

data "http" "centos_stream_10_aarch64" {
  url = "https://mirror.stream.centos.org/10-stream/BaseOS/aarch64/iso/SHA256SUM"
}

data "http" "fedora_43_x86_64" {
  url = "https://dl.fedoraproject.org/pub/fedora/linux/releases/43/Server/x86_64/iso/Fedora-Server-43-${var.fedora_point_release_43}-x86_64-CHECKSUM"
}

data "http" "fedora_43_aarch64" {
  url = "https://dl.fedoraproject.org/pub/fedora/linux/releases/43/Server/aarch64/iso/Fedora-Server-43-${var.fedora_point_release_43}-aarch64-CHECKSUM"
}

data "http" "fedora_44_x86_64" {
  url = "https://dl.fedoraproject.org/pub/fedora/linux/releases/44/Server/x86_64/iso/Fedora-Server-44-${var.fedora_point_release_44}-x86_64-CHECKSUM"
}

data "http" "fedora_44_aarch64" {
  url = "https://dl.fedoraproject.org/pub/fedora/linux/releases/44/Server/aarch64/iso/Fedora-Server-44-${var.fedora_point_release_44}-aarch64-CHECKSUM"
}

data "http" "fedora_45_x86_64" {
  url = "https://dl.fedoraproject.org/pub/fedora/linux/releases/45/Server/x86_64/iso/Fedora-Server-45-${var.fedora_point_release_45}-x86_64-CHECKSUM"
}

data "http" "fedora_45_aarch64" {
  url = "https://dl.fedoraproject.org/pub/fedora/linux/releases/45/Server/aarch64/iso/Fedora-Server-45-${var.fedora_point_release_45}-aarch64-CHECKSUM"
}

variable "iso_url_kitten_10_x86_64" {
  description = "The latest AlmaLinux OS Kitten 10 x86_64 ISO"

  type    = string
  default = "https://kitten.repo.almalinux.org/10-kitten/isos/x86_64/AlmaLinux-Kitten-10-latest-x86_64-boot.iso"
}

variable "iso_checksum_kitten_10_x86_64" {
  description = "The checksum of latest AlmaLinux OS Kitten 10 x86_64 ISO"

  type    = string
  default = "file:https://kitten.repo.almalinux.org/10-kitten/isos/x86_64/CHECKSUM"
}

variable "iso_url_kitten_10_aarch64" {
  description = "The latest AlmaLinux OS Kitten 10 AArch64 ISO"

  type    = string
  default = "https://kitten.repo.almalinux.org/10-kitten/isos/aarch64/AlmaLinux-Kitten-10-latest-aarch64-boot.iso"
}

variable "iso_checksum_kitten_10_aarch64" {
  description = "The checksum of latest AlmaLinux OS Kitten 10 AArch64 ISO"

  type    = string
  default = "file:https://kitten.repo.almalinux.org/10-kitten/isos/aarch64/CHECKSUM"
}

# Common

variable "headless" {
  description = "Disable GUI"

  type    = bool
  default = true
}

variable "boot_wait" {
  description = "Time to wait before typing boot command"

  type    = string
  default = "30s"
}

variable "cpus" {
  description = "The number of virtual cpus"

  type    = number
  default = 4
}

variable "memory_x86_64" {
  description = "The amount of memory to use when building the x86_64 VM in megabytes"

  type    = number
  default = 3072
}

variable "memory_aarch64" {
  description = "The amount of memory to use when building the AArch64 VM in megabytes"

  type    = number
  default = 4096
}

variable "http_directory" {
  description = "Path to a directory to serve kickstart files"

  type    = string
  default = "http"
}

variable "ssh_timeout" {
  description = "The time to wait for SSH to become available"

  type    = string
  default = "3600s"
}

variable "root_shutdown_command" {
  description = "The command to use to gracefully shut down the machine"

  type    = string
  default = "/sbin/shutdown -hP now"
}

variable "alpine_shutdown_command" {
  description = "The command to use to gracefully shut down Alpine Linux (BusyBox)"

  type    = string
  default = "/sbin/poweroff"
}

variable "freebsd_shutdown_command" {
  description = "The command to use to gracefully shut down FreeBSD"

  type    = string
  default = "/sbin/shutdown -p now"
}

variable "qemu_binary" {
  description = "Path of QEMU binary"

  type    = string
  default = null
}

variable "host_path" {
  description = "Host PATH environment variable preserved for Ansible provisioner"

  type    = string
  default = env("PATH")
}

locals {
  ansible_path = "/tmp/ansible-venv/bin:${var.host_path != "" ? var.host_path : "/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin"}"
}

variable "ovmf_code" {
  description = "Path of OVMF code file"

  type    = string
  default = "/usr/share/OVMF/OVMF_CODE_4M.secboot.fd"
}

variable "ovmf_vars" {
  description = "Path of OVMF variables file"

  type    = string
  default = "/usr/share/OVMF/OVMF_VARS_4M.fd"
}

# aarch64 QEMU knobs. The defaults reproduce the build on an arm64 host
# (KVM, host CPU). On a host without an arm64 KVM (e.g. an x86_64 build
# host) pass these to run the whole install under TCG full-system emulation:
#   -var aarch64_accelerator=tcg -var aarch64_cpu_model=neoverse-v1,pauth-impdef=on
#   -var aarch64_grub_hold=true -var aarch64_extra_kernel_args=console=ttyAMA0
#   -var aarch64_console_log=<file>
variable "aarch64_accelerator" {
  description = "Packer 'accelerator' of the aarch64 GenericCloud sources: 'kvm' on an arm64 host, 'tcg' to emulate on any host"

  type    = string
  default = "kvm"
}

variable "aarch64_cpu_model" {
  description = "QEMU CPU model of the aarch64 GenericCloud sources: 'host' under KVM; under TCG 'neoverse-v1,pauth-impdef=on' (pointer authentication, LSE and SVE but not FEAT_MOPS, whose emulation faults; with the cheap pointer-authentication algorithm)"

  type    = string
  default = "host"
}

variable "aarch64_console_log" {
  description = "If set, capture the aarch64 guest's serial console (PL011, ttyAMA0) into this file"

  type    = string
  default = ""
}

variable "aarch64_extra_kernel_args" {
  description = "Extra installer kernel arguments typed at the end of the aarch64 GenericCloud boot commands; empty on the arm64 host. The TCG build passes console=ttyAMA0 so anaconda's output reaches the captured serial console"

  type    = string
  default = ""
}

variable "aarch64_grub_hold" {
  description = "Start the aarch64 GenericCloud boot commands with 90 s of once-a-second keypresses GRUB's menu ignores, then move to the plain Install entry. Under TCG the UEFI firmware needs an unpredictable time to reach GRUB; off on the arm64 host"

  type    = bool
  default = false
}

variable "aavmf_code" {
  description = "Path of AAVMF code file"

  type    = string
  default = "/usr/share/AAVMF/AAVMF_CODE.fd"
}

# Generic Cloud (Cloud-init)

variable "gencloud_disk_size" {
  description = "The size in GB of hard disk of VM"

  type    = string
  default = "5G"
}

variable "freebsd_disk_size" {
  description = "Virtual disk size for FreeBSD GenericCloud builds (official BASIC-CLOUDINIT images have a ~6.03 GiB virtual size, so 5G would fail qemu-img resize)"

  type    = string
  default = "7G"
}

variable "gencloud_ssh_username" {
  description = "The username to connect to SSH with"

  type    = string
  default = "root"
}

variable "gencloud_ssh_password" {
  description = "A plaintext password to use to authenticate with SSH"

  type    = string
  default = "packer"
}

local "gencloud_boot_command_8_x86_64" {
  expression = [
    "c<wait>",
    "linuxefi",
    " /images/pxeboot/vmlinuz",
    " inst.stage2=hd:LABEL=AlmaLinux-8-${local.os_ver_minor_8}-x86_64-dvd ro",
    " inst.text biosdevname=0 net.ifnames=0",
    " inst.ks=http://{{ .HTTPIP }}:{{ .HTTPPort }}/almalinux-8.gencloud-x86_64.ks",
    "<enter>",
    "initrdefi /images/pxeboot/initrd.img",
    "<enter>",
    "boot<enter><wait>",
  ]
}

# Prefix of the aarch64 GenericCloud boot commands when aarch64_grub_hold is
# set (TCG). The emulated UEFI firmware takes an unpredictable time to reach
# GRUB, so instead of guessing the moment press a key GRUB's menu ignores once
# a second for 90 s from right after the VM starts: presses during the
# firmware are ignored, the first one that reaches the menu stops its
# countdown. Then move up from the ISO's default entry ("Test this media &
# install", whose rd.live.check hashes the whole ISO for the better part of an
# hour under emulation) to the plain "Install" entry; the "e" / "c" of the
# commands below then act on that entry.
local "aarch64_boot_prefix" {
  expression = var.aarch64_grub_hold ? concat(
    [for i in range(90) : "<spacebar><wait1>"],
    ["<up><wait1>"],
  ) : []
}

local "gencloud_boot_command_8_aarch64" {
  expression = [
    "c<wait>",
    "linux /images/pxeboot/vmlinuz",
    " inst.stage2=hd:LABEL=AlmaLinux-8-${local.os_ver_minor_8}-aarch64-dvd ro",
    " inst.text biosdevname=0 net.ifnames=0",
    " inst.ks=http://{{ .HTTPIP }}:{{ .HTTPPort }}/almalinux-8.gencloud-aarch64.ks",
    " ${var.aarch64_extra_kernel_args}",
    "<enter>",
    "initrd /images/pxeboot/initrd.img",
    "<enter>",
    "boot<enter><wait>",
  ]
}

variable "gencloud_boot_command_9_x86_64" {
  description = "Boot command for AlmaLinux OS 9 Generic Cloud x86_64"

  type = list(string)
  default = [
    "e",
    "<down><down>",
    "<leftCtrlOn>e<leftCtrlOff>",
    "<spacebar>",
    "biosdevname=0",
    "<spacebar>",
    "net.ifnames=0",
    "<spacebar>",
    "inst.text",
    "<spacebar>",
    "inst.ks=http://{{ .HTTPIP }}:{{ .HTTPPort }}/almalinux-9.gencloud-x86_64.ks",
    "<leftCtrlOn>x<leftCtrlOff>",
  ]
}

variable "gencloud_boot_command_9_aarch64" {
  description = "Boot command for AlmaLinux OS 9 Generic Cloud AArch64"

  type = list(string)

  default = [
    "e",
    "<down><down>",
    "<leftCtrlOn>e<leftCtrlOff>",
    "<spacebar>",
    "biosdevname=0",
    "<spacebar>",
    "net.ifnames=0",
    "<spacebar>",
    "inst.text",
    "<spacebar>",
    "inst.ks=http://{{ .HTTPIP }}:{{ .HTTPPort }}/almalinux-9.gencloud-aarch64.ks",
    "<leftCtrlOn>x<leftCtrlOff>",
  ]
}

variable "gencloud_boot_command_kitten_10_x86_64" {
  description = "Boot command for AlmaLinux OS Kitten 10 Generic Cloud x86_64"

  type = list(string)
  default = [
    "e",
    "<down><down>",
    "<leftCtrlOn>e<leftCtrlOff>",
    "<spacebar>",
    "biosdevname=0",
    "<spacebar>",
    "net.ifnames=0",
    "<spacebar>",
    "inst.text",
    "<spacebar>",
    "inst.ks=http://{{ .HTTPIP }}:{{ .HTTPPort }}/almalinux-kitten-10.gencloud-x86_64.ks",
    "<leftCtrlOn>x<leftCtrlOff>",
  ]
}

variable "gencloud_boot_command_kitten_10_aarch64" {
  description = "Boot command for AlmaLinux OS Kitten 10 Generic Cloud AArch64"

  type = list(string)

  default = [
    "e",
    "<down><down>",
    "<leftCtrlOn>e<leftCtrlOff>",
    "<spacebar>",
    "biosdevname=0",
    "<spacebar>",
    "net.ifnames=0",
    "<spacebar>",
    "inst.text",
    "<spacebar>",
    "inst.ks=http://{{ .HTTPIP }}:{{ .HTTPPort }}/almalinux-kitten-10.gencloud-aarch64.ks",
    "<leftCtrlOn>x<leftCtrlOff>",
  ]
}

variable "gencloud_boot_command_10_x86_64" {
  description = "Boot command for AlmaLinux OS 10 Generic Cloud x86_64"

  type = list(string)
  default = [
    "e",
    "<down><down>",
    "<leftCtrlOn>e<leftCtrlOff>",
    "<spacebar>",
    "biosdevname=0",
    "<spacebar>",
    "net.ifnames=0",
    "<spacebar>",
    "inst.text",
    "<spacebar>",
    "inst.ks=http://{{ .HTTPIP }}:{{ .HTTPPort }}/almalinux-10.gencloud-x86_64.ks",
    "<leftCtrlOn>x<leftCtrlOff>",
  ]
}

variable "gencloud_boot_command_10_aarch64" {
  description = "Boot command for AlmaLinux OS 10 Generic Cloud AArch64"

  type = list(string)

  default = [
    "e",
    "<down><down>",
    "<leftCtrlOn>e<leftCtrlOff>",
    "<spacebar>",
    "biosdevname=0",
    "<spacebar>",
    "net.ifnames=0",
    "<spacebar>",
    "inst.text",
    "<spacebar>",
    "inst.ks=http://{{ .HTTPIP }}:{{ .HTTPPort }}/almalinux-10.gencloud-aarch64.ks",
    "<leftCtrlOn>x<leftCtrlOff>",
  ]
}

# Rocky Linux boot commands

local "gencloud_boot_command_rocky_8_x86_64" {
  expression = [
    "c<wait>",
    "linuxefi",
    " /images/pxeboot/vmlinuz",
    " inst.stage2=hd:LABEL=Rocky-8-${local.os_ver_minor_rocky_8}-x86_64-dvd ro",
    " inst.text biosdevname=0 net.ifnames=0",
    " inst.ks=http://{{ .HTTPIP }}:{{ .HTTPPort }}/rockylinux-8.gencloud-x86_64.ks",
    "<enter>",
    "initrdefi /images/pxeboot/initrd.img",
    "<enter>",
    "boot<enter><wait>",
  ]
}

local "gencloud_boot_command_rocky_8_aarch64" {
  expression = [
    "c<wait>",
    "linux /images/pxeboot/vmlinuz",
    " inst.stage2=hd:LABEL=Rocky-8-${local.os_ver_minor_rocky_8}-aarch64-dvd ro",
    " inst.text biosdevname=0 net.ifnames=0",
    " inst.ks=http://{{ .HTTPIP }}:{{ .HTTPPort }}/rockylinux-8.gencloud-aarch64.ks",
    " ${var.aarch64_extra_kernel_args}",
    "<enter>",
    "initrd /images/pxeboot/initrd.img",
    "<enter>",
    "boot<enter><wait>",
  ]
}

variable "gencloud_boot_command_rocky_9_x86_64" {
  description = "Boot command for Rocky Linux 9 Generic Cloud x86_64"

  type = list(string)
  default = [
    "e",
    "<down><down>",
    "<leftCtrlOn>e<leftCtrlOff>",
    "<spacebar>",
    "biosdevname=0",
    "<spacebar>",
    "net.ifnames=0",
    "<spacebar>",
    "inst.text",
    "<spacebar>",
    "inst.ks=http://{{ .HTTPIP }}:{{ .HTTPPort }}/rockylinux-9.gencloud-x86_64.ks",
    "<leftCtrlOn>x<leftCtrlOff>",
  ]
}

variable "gencloud_boot_command_rocky_9_aarch64" {
  description = "Boot command for Rocky Linux 9 Generic Cloud AArch64"

  type = list(string)

  default = [
    "e",
    "<down><down>",
    "<leftCtrlOn>e<leftCtrlOff>",
    "<spacebar>",
    "biosdevname=0",
    "<spacebar>",
    "net.ifnames=0",
    "<spacebar>",
    "inst.text",
    "<spacebar>",
    "inst.ks=http://{{ .HTTPIP }}:{{ .HTTPPort }}/rockylinux-9.gencloud-aarch64.ks",
    "<leftCtrlOn>x<leftCtrlOff>",
  ]
}

variable "gencloud_boot_command_rocky_10_x86_64" {
  description = "Boot command for Rocky Linux 10 Generic Cloud x86_64"

  type = list(string)
  default = [
    "e",
    "<down><down>",
    "<leftCtrlOn>e<leftCtrlOff>",
    "<spacebar>",
    "biosdevname=0",
    "<spacebar>",
    "net.ifnames=0",
    "<spacebar>",
    "inst.text",
    "<spacebar>",
    "inst.ks=http://{{ .HTTPIP }}:{{ .HTTPPort }}/rockylinux-10.gencloud-x86_64.ks",
    "<leftCtrlOn>x<leftCtrlOff>",
  ]
}

variable "gencloud_boot_command_rocky_10_aarch64" {
  description = "Boot command for Rocky Linux 10 Generic Cloud AArch64"

  type = list(string)

  default = [
    "e",
    "<down><down>",
    "<leftCtrlOn>e<leftCtrlOff>",
    "<spacebar>",
    "biosdevname=0",
    "<spacebar>",
    "net.ifnames=0",
    "<spacebar>",
    "inst.text",
    "<spacebar>",
    "inst.ks=http://{{ .HTTPIP }}:{{ .HTTPPort }}/rockylinux-10.gencloud-aarch64.ks",
    "<leftCtrlOn>x<leftCtrlOff>",
  ]
}

# Oracle Linux boot commands

local "gencloud_boot_command_ol_8_x86_64" {
  expression = [
    "c<wait>",
    "linuxefi",
    " /images/pxeboot/vmlinuz",
    " inst.stage2=hd:LABEL=OL-8-${local.os_ver_minor_ol_8}-0-BaseOS-x86_64 ro",
    " inst.text biosdevname=0 net.ifnames=0",
    " inst.ks=http://{{ .HTTPIP }}:{{ .HTTPPort }}/oraclelinux-8.gencloud-x86_64.ks",
    "<enter>",
    "initrdefi /images/pxeboot/initrd.img",
    "<enter>",
    "boot<enter><wait>",
  ]
}

local "gencloud_boot_command_ol_8_aarch64" {
  expression = [
    "c<wait>",
    "linux /images/pxeboot/vmlinuz",
    " inst.stage2=hd:LABEL=OL-8-${local.os_ver_minor_ol_8}-0-BaseOS-aarch64 ro",
    " inst.text biosdevname=0 net.ifnames=0",
    " inst.ks=http://{{ .HTTPIP }}:{{ .HTTPPort }}/oraclelinux-8.gencloud-aarch64.ks",
    " ${var.aarch64_extra_kernel_args}",
    "<enter>",
    "initrd /images/pxeboot/initrd.img",
    "<enter>",
    "boot<enter><wait>",
  ]
}

variable "gencloud_boot_command_ol_9_x86_64" {
  description = "Boot command for Oracle Linux 9 Generic Cloud x86_64"

  type = list(string)
  default = [
    "e",
    "<down><down>",
    "<leftCtrlOn>e<leftCtrlOff>",
    "<spacebar>",
    "biosdevname=0",
    "<spacebar>",
    "net.ifnames=0",
    "<spacebar>",
    "inst.text",
    "<spacebar>",
    "inst.ks=http://{{ .HTTPIP }}:{{ .HTTPPort }}/oraclelinux-9.gencloud-x86_64.ks",
    "<leftCtrlOn>x<leftCtrlOff>",
  ]
}

variable "gencloud_boot_command_ol_9_aarch64" {
  description = "Boot command for Oracle Linux 9 Generic Cloud AArch64"

  type = list(string)
  default = [
    "e",
    "<down><down>",
    "<leftCtrlOn>e<leftCtrlOff>",
    "<spacebar>",
    "biosdevname=0",
    "<spacebar>",
    "net.ifnames=0",
    "<spacebar>",
    "inst.text",
    "<spacebar>",
    "inst.ks=http://{{ .HTTPIP }}:{{ .HTTPPort }}/oraclelinux-9.gencloud-aarch64.ks",
    "<leftCtrlOn>x<leftCtrlOff>",
  ]
}

variable "gencloud_boot_command_ol_10_x86_64" {
  description = "Boot command for Oracle Linux 10 Generic Cloud x86_64"

  type = list(string)
  default = [
    "e",
    "<down><down>",
    "<leftCtrlOn>e<leftCtrlOff>",
    "<spacebar>",
    "biosdevname=0",
    "<spacebar>",
    "net.ifnames=0",
    "<spacebar>",
    "inst.text",
    "<spacebar>",
    "inst.ks=http://{{ .HTTPIP }}:{{ .HTTPPort }}/oraclelinux-10.gencloud-x86_64.ks",
    "<leftCtrlOn>x<leftCtrlOff>",
  ]
}

variable "gencloud_boot_command_ol_10_aarch64" {
  description = "Boot command for Oracle Linux 10 Generic Cloud AArch64"

  type = list(string)
  default = [
    "e",
    "<down><down>",
    "<leftCtrlOn>e<leftCtrlOff>",
    "<spacebar>",
    "biosdevname=0",
    "<spacebar>",
    "net.ifnames=0",
    "<spacebar>",
    "inst.text",
    "<spacebar>",
    "inst.ks=http://{{ .HTTPIP }}:{{ .HTTPPort }}/oraclelinux-10.gencloud-aarch64.ks",
    "<leftCtrlOn>x<leftCtrlOff>",
  ]
}

# CentOS Stream 9 boot commands

variable "gencloud_boot_command_centos_stream_9_x86_64" {
  description = "Boot command for CentOS Stream 9 Generic Cloud x86_64"

  type = list(string)
  default = [
    "e",
    "<down><down>",
    "<leftCtrlOn>e<leftCtrlOff>",
    "<spacebar>",
    "biosdevname=0",
    "<spacebar>",
    "net.ifnames=0",
    "<spacebar>",
    "inst.text",
    "<spacebar>",
    "inst.ks=http://{{ .HTTPIP }}:{{ .HTTPPort }}/centos-stream-9.gencloud-x86_64.ks",
    "<leftCtrlOn>x<leftCtrlOff>",
  ]
}

variable "gencloud_boot_command_centos_stream_9_aarch64" {
  description = "Boot command for CentOS Stream 9 Generic Cloud AArch64"

  type = list(string)

  default = [
    "e",
    "<down><down>",
    "<leftCtrlOn>e<leftCtrlOff>",
    "<spacebar>",
    "biosdevname=0",
    "<spacebar>",
    "net.ifnames=0",
    "<spacebar>",
    "inst.text",
    "<spacebar>",
    "inst.ks=http://{{ .HTTPIP }}:{{ .HTTPPort }}/centos-stream-9.gencloud-aarch64.ks",
    "<leftCtrlOn>x<leftCtrlOff>",
  ]
}

# CentOS Stream 10 boot commands

variable "gencloud_boot_command_centos_stream_10_x86_64" {
  description = "Boot command for CentOS Stream 10 Generic Cloud x86_64"

  type = list(string)
  default = [
    "e",
    "<down><down>",
    "<leftCtrlOn>e<leftCtrlOff>",
    "<spacebar>",
    "biosdevname=0",
    "<spacebar>",
    "net.ifnames=0",
    "<spacebar>",
    "inst.text",
    "<spacebar>",
    "inst.ks=http://{{ .HTTPIP }}:{{ .HTTPPort }}/centos-stream-10.gencloud-x86_64.ks",
    "<leftCtrlOn>x<leftCtrlOff>",
  ]
}

variable "gencloud_boot_command_centos_stream_10_aarch64" {
  description = "Boot command for CentOS Stream 10 Generic Cloud AArch64"

  type = list(string)

  default = [
    "e",
    "<down><down>",
    "<leftCtrlOn>e<leftCtrlOff>",
    "<spacebar>",
    "biosdevname=0",
    "<spacebar>",
    "net.ifnames=0",
    "<spacebar>",
    "inst.text",
    "<spacebar>",
    "inst.ks=http://{{ .HTTPIP }}:{{ .HTTPPort }}/centos-stream-10.gencloud-aarch64.ks",
    "<leftCtrlOn>x<leftCtrlOff>",
  ]
}

# Fedora 43 boot commands

variable "gencloud_boot_command_fedora_43_x86_64" {
  description = "Boot command for Fedora 43 Generic Cloud x86_64"

  type = list(string)
  default = [
    "<wait10s>",
    "c<wait>",
    "linux /images/pxeboot/vmlinuz biosdevname=0 net.ifnames=0 inst.text inst.ks=http://{{ .HTTPIP }}:{{ .HTTPPort }}/fedora-43.gencloud-x86_64.ks<enter><wait>",
    "initrd /images/pxeboot/initrd.img<enter><wait>",
    "boot<enter>",
  ]
}

variable "gencloud_boot_command_fedora_43_aarch64" {
  description = "Boot command for Fedora 43 Generic Cloud AArch64"

  type = list(string)
  default = [
    "<wait10s>",
    "c<wait>",
    "linux /images/pxeboot/vmlinuz biosdevname=0 net.ifnames=0 inst.text inst.ks=http://{{ .HTTPIP }}:{{ .HTTPPort }}/fedora-43.gencloud-aarch64.ks<enter><wait>",
    "initrd /images/pxeboot/initrd.img<enter><wait>",
    "boot<enter>",
  ]
}

# Fedora 44 boot commands

variable "gencloud_boot_command_fedora_44_x86_64" {
  description = "Boot command for Fedora 44 Generic Cloud x86_64"

  type = list(string)
  default = [
    "<wait10s>",
    "c<wait>",
    "linux /images/pxeboot/vmlinuz biosdevname=0 net.ifnames=0 inst.text inst.ks=http://{{ .HTTPIP }}:{{ .HTTPPort }}/fedora-44.gencloud-x86_64.ks<enter><wait>",
    "initrd /images/pxeboot/initrd.img<enter><wait>",
    "boot<enter>",
  ]
}

variable "gencloud_boot_command_fedora_44_aarch64" {
  description = "Boot command for Fedora 44 Generic Cloud AArch64"

  type = list(string)
  default = [
    "<wait10s>",
    "c<wait>",
    "linux /images/pxeboot/vmlinuz biosdevname=0 net.ifnames=0 inst.text inst.ks=http://{{ .HTTPIP }}:{{ .HTTPPort }}/fedora-44.gencloud-aarch64.ks<enter><wait>",
    "initrd /images/pxeboot/initrd.img<enter><wait>",
    "boot<enter>",
  ]
}

# Fedora 45 boot commands

variable "gencloud_boot_command_fedora_45_x86_64" {
  description = "Boot command for Fedora 45 Generic Cloud x86_64"

  type = list(string)
  default = [
    "<wait10s>",
    "c<wait>",
    "linux /images/pxeboot/vmlinuz biosdevname=0 net.ifnames=0 inst.text inst.ks=http://{{ .HTTPIP }}:{{ .HTTPPort }}/fedora-45.gencloud-x86_64.ks<enter><wait>",
    "initrd /images/pxeboot/initrd.img<enter><wait>",
    "boot<enter>",
  ]
}

variable "gencloud_boot_command_fedora_45_aarch64" {
  description = "Boot command for Fedora 45 Generic Cloud AArch64"

  type = list(string)

  default = [
    "<wait10s>",
    "c<wait>",
    "linux /images/pxeboot/vmlinuz biosdevname=0 net.ifnames=0 inst.text inst.ks=http://{{ .HTTPIP }}:{{ .HTTPPort }}/fedora-45.gencloud-aarch64.ks<enter><wait>",
    "initrd /images/pxeboot/initrd.img<enter><wait>",
    "boot<enter>",
  ]
}

# Debian/Ubuntu versions

variable "os_ver_debian_11" {
  description = "Debian 11 version"

  type    = string
  default = "11.11.0"
}

variable "os_ver_debian_12" {
  description = "Debian 12 version"

  type    = string
  default = "12.15.0"
}

variable "os_ver_debian_13" {
  description = "Debian 13 version"

  type    = string
  default = "13.6.0"
}

variable "os_ver_ubuntu_2204" {
  description = "Ubuntu 22.04 version"

  type    = string
  default = "22.04.5"
}

variable "os_ver_ubuntu_2404" {
  description = "Ubuntu 24.04 version"

  type    = string
  default = "24.04.4"
}

variable "os_ver_ubuntu_2604" {
  description = "Ubuntu 26.04 version"

  type    = string
  default = "26.04"
}

# Debian Generic Cloud image URLs and checksums
# Architecture mapping: Packer uses x86_64/aarch64, Debian cloud images use amd64/arm64
# Codenames: bullseye (11), bookworm (12), trixie (13)

locals {
  debian_11_cloudimg_url_x86_64       = "https://cloud.debian.org/images/cloud/bullseye/latest/debian-11-genericcloud-amd64.qcow2"
  debian_11_cloudimg_checksum_x86_64  = "file:https://cloud.debian.org/images/cloud/bullseye/latest/SHA512SUMS"
  debian_11_cloudimg_url_aarch64      = "https://cloud.debian.org/images/cloud/bullseye/latest/debian-11-genericcloud-arm64.qcow2"
  debian_11_cloudimg_checksum_aarch64 = "file:https://cloud.debian.org/images/cloud/bullseye/latest/SHA512SUMS"

  debian_12_cloudimg_url_x86_64       = "https://cloud.debian.org/images/cloud/bookworm/latest/debian-12-genericcloud-amd64.qcow2"
  debian_12_cloudimg_checksum_x86_64  = "file:https://cloud.debian.org/images/cloud/bookworm/latest/SHA512SUMS"
  debian_12_cloudimg_url_aarch64      = "https://cloud.debian.org/images/cloud/bookworm/latest/debian-12-genericcloud-arm64.qcow2"
  debian_12_cloudimg_checksum_aarch64 = "file:https://cloud.debian.org/images/cloud/bookworm/latest/SHA512SUMS"

  debian_13_cloudimg_url_x86_64       = "https://cloud.debian.org/images/cloud/trixie/latest/debian-13-genericcloud-amd64.qcow2"
  debian_13_cloudimg_checksum_x86_64  = "file:https://cloud.debian.org/images/cloud/trixie/latest/SHA512SUMS"
  debian_13_cloudimg_url_aarch64      = "https://cloud.debian.org/images/cloud/trixie/latest/debian-13-genericcloud-arm64.qcow2"
  debian_13_cloudimg_checksum_aarch64 = "file:https://cloud.debian.org/images/cloud/trixie/latest/SHA512SUMS"
}

# Ubuntu Cloud Image URLs and checksums
# Codenames: jammy (22.04), noble (24.04), resolute (26.04)

locals {
  ubuntu_2204_cloudimg_url_x86_64       = "https://cloud-images.ubuntu.com/releases/22.04/release/ubuntu-22.04-server-cloudimg-amd64.img"
  ubuntu_2204_cloudimg_checksum_x86_64  = "file:https://cloud-images.ubuntu.com/releases/22.04/release/SHA256SUMS"
  ubuntu_2204_cloudimg_url_aarch64      = "https://cloud-images.ubuntu.com/releases/22.04/release/ubuntu-22.04-server-cloudimg-arm64.img"
  ubuntu_2204_cloudimg_checksum_aarch64 = "file:https://cloud-images.ubuntu.com/releases/22.04/release/SHA256SUMS"

  ubuntu_2404_cloudimg_url_x86_64       = "https://cloud-images.ubuntu.com/releases/24.04/release/ubuntu-24.04-server-cloudimg-amd64.img"
  ubuntu_2404_cloudimg_checksum_x86_64  = "file:https://cloud-images.ubuntu.com/releases/24.04/release/SHA256SUMS"
  ubuntu_2404_cloudimg_url_aarch64      = "https://cloud-images.ubuntu.com/releases/24.04/release/ubuntu-24.04-server-cloudimg-arm64.img"
  ubuntu_2404_cloudimg_checksum_aarch64 = "file:https://cloud-images.ubuntu.com/releases/24.04/release/SHA256SUMS"

  ubuntu_2604_cloudimg_url_x86_64       = "https://cloud-images.ubuntu.com/releases/server/server/26.04/release/ubuntu-26.04-server-cloudimg-amd64.img"
  ubuntu_2604_cloudimg_checksum_x86_64  = "file:https://cloud-images.ubuntu.com/releases/server/server/26.04/release/SHA256SUMS"
  ubuntu_2604_cloudimg_url_aarch64      = "https://cloud-images.ubuntu.com/releases/server/server/26.04/release/ubuntu-26.04-server-cloudimg-arm64.img"
  ubuntu_2604_cloudimg_checksum_aarch64 = "file:https://cloud-images.ubuntu.com/releases/server/server/26.04/release/SHA256SUMS"
}

locals {
  ubuntu_cloudimg_seed = {
    "meta-data"      = <<-EOF
      instance-id: packer-ubuntu-cloudimg
      local-hostname: ubuntu
    EOF
    "user-data"      = <<-EOF
      #cloud-config
      disable_root: false
      ssh_pwauth: true
      chpasswd:
        expire: false
        users:
          - name: root
            password: ${var.gencloud_ssh_password}
            type: text
      write_files:
        - path: /etc/ssh/sshd_config.d/99-packer-root-login.conf
          content: |
            PermitRootLogin yes
      runcmd:
        - [ systemctl, unmask, ssh.service ]
        - [ systemctl, enable, ssh.service ]
        - [ systemctl, restart, ssh.service ]
    EOF
    "network-config" = <<-EOF
      version: 2
      ethernets:
        build:
          match:
            name: "e*"
          dhcp4: true
          dhcp6: false
          optional: true
    EOF
  }
}

locals {
  debian_cloudimg_seed = {
    "meta-data"      = <<-EOF
      instance-id: packer-debian-cloudimg
      local-hostname: debian
    EOF
    "user-data"      = <<-EOF
      #cloud-config
      disable_root: false
      ssh_pwauth: true
      chpasswd:
        expire: false
        users:
          - name: root
            password: ${var.gencloud_ssh_password}
            type: text
      write_files:
        - path: /etc/ssh/sshd_config.d/99-packer-root-login.conf
          content: |
            PermitRootLogin yes
      runcmd:
        - [ systemctl, unmask, ssh.service ]
        - [ systemctl, enable, ssh.service ]
        - [ systemctl, restart, ssh.service ]
    EOF
    "network-config" = <<-EOF
      version: 2
      ethernets:
        build:
          match:
            name: "e*"
          dhcp4: true
          dhcp6: false
          optional: true
    EOF
  }
}

# Debian 11 (bullseye) cloud images bring the network up with ifupdown, i.e.
# cloud-init's eni renderer, which cannot render the name match of the
# network-config above: it would configure an interface literally named
# "build" and the build never gets network. Ship no network-config for
# Debian 11: on its first boot cloud-init falls back to DHCP on the first NIC
# under its real name, which every renderer handles.
# Additionally, Debian 11 ships cloud-init 20.4.1 (which uses chpasswd.list
# rather than chpasswd.users), and bullseye-security has moved to
# archive.debian.org.
locals {
  debian_11_cloudimg_seed = {
    "meta-data" = <<-EOF
      instance-id: packer-debian-cloudimg
      local-hostname: debian
    EOF
    "user-data" = <<-EOF
      #cloud-config
      disable_root: false
      ssh_pwauth: true
      chpasswd:
        expire: false
        list: |
          root:${var.gencloud_ssh_password}
      write_files:
        - path: /etc/ssh/sshd_config.d/99-packer-root-login.conf
          content: |
            PermitRootLogin yes
      runcmd:
        - [ sh, -c, "sed -i -E 's|https?://security\\.debian\\.org/debian-security|http://archive.debian.org/debian-security|g' /etc/apt/sources.list /etc/apt/sources.list.d/* 2>/dev/null || true" ]
        - [ systemctl, unmask, ssh.service ]
        - [ systemctl, enable, ssh.service ]
        - [ systemctl, restart, ssh.service ]
    EOF
  }
}

# The aarch64 GenericCloud boot commands as the gencloud templates use them:
# the TCG prefix (empty on the arm64 host) plus the command, with the extra
# installer arguments (empty on the arm64 host) typed before GRUB's Ctrl-X.
# The 8 and Rocky 8 commands are GRUB command-line sequences that carry the
# extra arguments on their "linux" line already.
local "aarch64_gencloud_boot_command_8" {
  expression = concat(local.aarch64_boot_prefix, local.gencloud_boot_command_8_aarch64)
}

local "aarch64_gencloud_boot_command_rocky_8" {
  expression = concat(local.aarch64_boot_prefix, local.gencloud_boot_command_rocky_8_aarch64)
}

local "aarch64_gencloud_boot_command_9" {
  expression = concat(
    local.aarch64_boot_prefix,
    slice(var.gencloud_boot_command_9_aarch64, 0, length(var.gencloud_boot_command_9_aarch64) - 1),
    var.aarch64_extra_kernel_args != "" ? ["<spacebar>", var.aarch64_extra_kernel_args] : [],
    [var.gencloud_boot_command_9_aarch64[length(var.gencloud_boot_command_9_aarch64) - 1]],
  )
}

local "aarch64_gencloud_boot_command_10" {
  expression = concat(
    local.aarch64_boot_prefix,
    slice(var.gencloud_boot_command_10_aarch64, 0, length(var.gencloud_boot_command_10_aarch64) - 1),
    var.aarch64_extra_kernel_args != "" ? ["<spacebar>", var.aarch64_extra_kernel_args] : [],
    [var.gencloud_boot_command_10_aarch64[length(var.gencloud_boot_command_10_aarch64) - 1]],
  )
}

local "aarch64_gencloud_boot_command_kitten_10" {
  expression = concat(
    local.aarch64_boot_prefix,
    slice(var.gencloud_boot_command_kitten_10_aarch64, 0, length(var.gencloud_boot_command_kitten_10_aarch64) - 1),
    var.aarch64_extra_kernel_args != "" ? ["<spacebar>", var.aarch64_extra_kernel_args] : [],
    [var.gencloud_boot_command_kitten_10_aarch64[length(var.gencloud_boot_command_kitten_10_aarch64) - 1]],
  )
}

local "aarch64_gencloud_boot_command_rocky_9" {
  expression = concat(
    local.aarch64_boot_prefix,
    slice(var.gencloud_boot_command_rocky_9_aarch64, 0, length(var.gencloud_boot_command_rocky_9_aarch64) - 1),
    var.aarch64_extra_kernel_args != "" ? ["<spacebar>", var.aarch64_extra_kernel_args] : [],
    [var.gencloud_boot_command_rocky_9_aarch64[length(var.gencloud_boot_command_rocky_9_aarch64) - 1]],
  )
}

local "aarch64_gencloud_boot_command_rocky_10" {
  expression = concat(
    local.aarch64_boot_prefix,
    slice(var.gencloud_boot_command_rocky_10_aarch64, 0, length(var.gencloud_boot_command_rocky_10_aarch64) - 1),
    var.aarch64_extra_kernel_args != "" ? ["<spacebar>", var.aarch64_extra_kernel_args] : [],
    [var.gencloud_boot_command_rocky_10_aarch64[length(var.gencloud_boot_command_rocky_10_aarch64) - 1]],
  )
}

local "aarch64_gencloud_boot_command_centos_stream_9" {
  expression = concat(
    local.aarch64_boot_prefix,
    slice(var.gencloud_boot_command_centos_stream_9_aarch64, 0, length(var.gencloud_boot_command_centos_stream_9_aarch64) - 1),
    var.aarch64_extra_kernel_args != "" ? ["<spacebar>", var.aarch64_extra_kernel_args] : [],
    [var.gencloud_boot_command_centos_stream_9_aarch64[length(var.gencloud_boot_command_centos_stream_9_aarch64) - 1]],
  )
}

local "aarch64_gencloud_boot_command_centos_stream_10" {
  expression = concat(
    local.aarch64_boot_prefix,
    slice(var.gencloud_boot_command_centos_stream_10_aarch64, 0, length(var.gencloud_boot_command_centos_stream_10_aarch64) - 1),
    var.aarch64_extra_kernel_args != "" ? ["<spacebar>", var.aarch64_extra_kernel_args] : [],
    [var.gencloud_boot_command_centos_stream_10_aarch64[length(var.gencloud_boot_command_centos_stream_10_aarch64) - 1]],
  )
}

# Fedora types its whole kernel command line as one "linux" element ending
# with the <enter>, so the extra installer arguments go in right before it.
local "aarch64_gencloud_boot_command_fedora_43" {
  expression = concat(
    local.aarch64_boot_prefix,
    var.aarch64_extra_kernel_args == "" ? var.gencloud_boot_command_fedora_43_aarch64 : [
      for s in var.gencloud_boot_command_fedora_43_aarch64 :
      can(regex("^linux ", s)) ? replace(s, "<enter><wait>", " ${var.aarch64_extra_kernel_args}<enter><wait>") : s
    ],
  )
}

# Fedora types its whole kernel command line as one "linux" element ending
# with the <enter>, so the extra installer arguments go in right before it.
local "aarch64_gencloud_boot_command_fedora_44" {
  expression = concat(
    local.aarch64_boot_prefix,
    var.aarch64_extra_kernel_args == "" ? var.gencloud_boot_command_fedora_44_aarch64 : [
      for s in var.gencloud_boot_command_fedora_44_aarch64 :
      can(regex("^linux ", s)) ? replace(s, "<enter><wait>", " ${var.aarch64_extra_kernel_args}<enter><wait>") : s
    ],
  )
}

# Fedora types its whole kernel command line as one "linux" element ending
# with the <enter>, so the extra installer arguments go in right before it.
local "aarch64_gencloud_boot_command_fedora_45" {
  expression = concat(
    local.aarch64_boot_prefix,
    var.aarch64_extra_kernel_args == "" ? var.gencloud_boot_command_fedora_45_aarch64 : [
      for s in var.gencloud_boot_command_fedora_45_aarch64 :
      can(regex("^linux ", s)) ? replace(s, "<enter><wait>", " ${var.aarch64_extra_kernel_args}<enter><wait>") : s
    ],
  )
}

local "aarch64_gencloud_boot_command_ol_8" {
  expression = concat(local.aarch64_boot_prefix, local.gencloud_boot_command_ol_8_aarch64)
}

local "aarch64_gencloud_boot_command_ol_9" {
  expression = concat(
    local.aarch64_boot_prefix,
    slice(var.gencloud_boot_command_ol_9_aarch64, 0, length(var.gencloud_boot_command_ol_9_aarch64) - 1),
    var.aarch64_extra_kernel_args != "" ? ["<spacebar>", var.aarch64_extra_kernel_args] : [],
    [var.gencloud_boot_command_ol_9_aarch64[length(var.gencloud_boot_command_ol_9_aarch64) - 1]],
  )
}

local "aarch64_gencloud_boot_command_ol_10" {
  expression = concat(
    local.aarch64_boot_prefix,
    slice(var.gencloud_boot_command_ol_10_aarch64, 0, length(var.gencloud_boot_command_ol_10_aarch64) - 1),
    var.aarch64_extra_kernel_args != "" ? ["<spacebar>", var.aarch64_extra_kernel_args] : [],
    [var.gencloud_boot_command_ol_10_aarch64[length(var.gencloud_boot_command_ol_10_aarch64) - 1]],
  )
}

# openSUSE versions

variable "os_ver_opensuse_leap_15_6" {
  description = "openSUSE Leap 15.6 version"

  type    = string
  default = "15.6"
}

variable "os_ver_opensuse_leap_16_0" {
  description = "openSUSE Leap 16.0 version"

  type    = string
  default = "16.0"
}

variable "os_ver_opensuse_leap_16_1" {
  description = "openSUSE Leap 16.1 version"

  type    = string
  default = "16.1"
}

# openSUSE Minimal-VM Cloud image URLs and checksums

locals {
  opensuse_leap_15_6_cloudimg_url_x86_64       = "https://download.opensuse.org/distribution/leap/${var.os_ver_opensuse_leap_15_6}/appliances/openSUSE-Leap-${var.os_ver_opensuse_leap_15_6}-Minimal-VM.x86_64-Cloud.qcow2"
  opensuse_leap_15_6_cloudimg_checksum_x86_64  = "file:https://download.opensuse.org/distribution/leap/${var.os_ver_opensuse_leap_15_6}/appliances/openSUSE-Leap-${var.os_ver_opensuse_leap_15_6}-Minimal-VM.x86_64-Cloud.qcow2.sha256"
  opensuse_leap_15_6_cloudimg_url_aarch64      = "https://download.opensuse.org/distribution/leap/${var.os_ver_opensuse_leap_15_6}/appliances/openSUSE-Leap-${var.os_ver_opensuse_leap_15_6}-Minimal-VM.aarch64-Cloud.qcow2"
  opensuse_leap_15_6_cloudimg_checksum_aarch64 = "file:https://download.opensuse.org/distribution/leap/${var.os_ver_opensuse_leap_15_6}/appliances/openSUSE-Leap-${var.os_ver_opensuse_leap_15_6}-Minimal-VM.aarch64-Cloud.qcow2.sha256"

  opensuse_leap_16_0_cloudimg_url_x86_64       = "https://download.opensuse.org/distribution/leap/${var.os_ver_opensuse_leap_16_0}/appliances/Leap-${var.os_ver_opensuse_leap_16_0}-Minimal-VM.x86_64-Cloud.qcow2"
  opensuse_leap_16_0_cloudimg_checksum_x86_64  = "file:https://download.opensuse.org/distribution/leap/${var.os_ver_opensuse_leap_16_0}/appliances/Leap-${var.os_ver_opensuse_leap_16_0}-Minimal-VM.x86_64-Cloud.qcow2.sha256"
  opensuse_leap_16_0_cloudimg_url_aarch64      = "https://download.opensuse.org/distribution/leap/${var.os_ver_opensuse_leap_16_0}/appliances/Leap-${var.os_ver_opensuse_leap_16_0}-Minimal-VM.aarch64-Cloud.qcow2"
  opensuse_leap_16_0_cloudimg_checksum_aarch64 = "file:https://download.opensuse.org/distribution/leap/${var.os_ver_opensuse_leap_16_0}/appliances/Leap-${var.os_ver_opensuse_leap_16_0}-Minimal-VM.aarch64-Cloud.qcow2.sha256"

  opensuse_leap_16_1_cloudimg_url_x86_64       = "https://download.opensuse.org/distribution/leap/${var.os_ver_opensuse_leap_16_1}/appliances/Leap-${var.os_ver_opensuse_leap_16_1}-Minimal-VM.x86_64-Cloud.qcow2"
  opensuse_leap_16_1_cloudimg_checksum_x86_64  = "file:https://download.opensuse.org/distribution/leap/${var.os_ver_opensuse_leap_16_1}/appliances/Leap-${var.os_ver_opensuse_leap_16_1}-Minimal-VM.x86_64-Cloud.qcow2.sha256"
  opensuse_leap_16_1_cloudimg_url_aarch64      = "https://download.opensuse.org/distribution/leap/${var.os_ver_opensuse_leap_16_1}/appliances/Leap-${var.os_ver_opensuse_leap_16_1}-Minimal-VM.aarch64-Cloud.qcow2"
  opensuse_leap_16_1_cloudimg_checksum_aarch64 = "file:https://download.opensuse.org/distribution/leap/${var.os_ver_opensuse_leap_16_1}/appliances/Leap-${var.os_ver_opensuse_leap_16_1}-Minimal-VM.aarch64-Cloud.qcow2.sha256"

  opensuse_tumbleweed_cloudimg_url_x86_64       = "https://download.opensuse.org/tumbleweed/appliances/openSUSE-Tumbleweed-Minimal-VM.x86_64-Cloud.qcow2"
  opensuse_tumbleweed_cloudimg_checksum_x86_64  = "file:https://download.opensuse.org/tumbleweed/appliances/openSUSE-Tumbleweed-Minimal-VM.x86_64-Cloud.qcow2.sha256"
  opensuse_tumbleweed_cloudimg_url_aarch64      = "https://download.opensuse.org/ports/aarch64/tumbleweed/appliances/openSUSE-Tumbleweed-Minimal-VM.aarch64-Cloud.qcow2"
  opensuse_tumbleweed_cloudimg_checksum_aarch64 = "file:https://download.opensuse.org/ports/aarch64/tumbleweed/appliances/openSUSE-Tumbleweed-Minimal-VM.aarch64-Cloud.qcow2.sha256"
}

# openSUSE NoCloud seed. Uses 00-packer-root-login.conf so it takes precedence
# over vendor drop-ins in /usr/etc/ssh/sshd_config.d/ (e.g. Leap 16.0+) and
# 50-cloud-init.conf; omits network-config so both wicked (Leap 15.6) and
# NetworkManager (Leap 16.x / Tumbleweed) fall back cleanly to DHCP.
locals {
  opensuse_cloudimg_seed = {
    "meta-data" = <<-EOF
      instance-id: packer-opensuse-cloudimg
      local-hostname: opensuse
    EOF
    "user-data" = <<-EOF
      #cloud-config
      disable_root: false
      chpasswd:
        expire: false
        list: |
          root:${var.gencloud_ssh_password}
      write_files:
        - path: /etc/ssh/sshd_config.d/00-packer-root-login.conf
          content: |
            PermitRootLogin yes
            PasswordAuthentication yes
      runcmd:
        - [ systemctl, unmask, sshd.service ]
        - [ systemctl, enable, sshd.service ]
        - [ systemctl, restart, sshd.service ]
    EOF
  }
}

# Alpine Linux versions

variable "os_ver_alpine_3_23" {
  description = "Alpine Linux 3.23 version"

  type    = string
  default = "3.23.4"
}

variable "os_ver_alpine_3_24" {
  description = "Alpine Linux 3.24 version"

  type    = string
  default = "3.24.4"
}

variable "os_ver_alpine_3_25" {
  description = "Alpine Linux 3.25 version"

  type    = string
  default = "3.25.0"
}

# Alpine Linux official cloud image URLs and checksums
# Alpine 3.23 ships per-firmware nocloud_alpine-*-uefi-cloudinit-r0.qcow2;
# Alpine 3.24+ ships unified Limine (BIOS+UEFI) alpine-*-cloudinit-r0.qcow2.

locals {
  alpine_3_23_cloudimg_url_x86_64       = "https://dl-cdn.alpinelinux.org/alpine/v3.23/releases/cloud/nocloud_alpine-${var.os_ver_alpine_3_23}-x86_64-uefi-cloudinit-r0.qcow2"
  alpine_3_23_cloudimg_checksum_x86_64  = "file:https://dl-cdn.alpinelinux.org/alpine/v3.23/releases/cloud/nocloud_alpine-${var.os_ver_alpine_3_23}-x86_64-uefi-cloudinit-r0.qcow2.sha512"
  alpine_3_23_cloudimg_url_aarch64      = "https://dl-cdn.alpinelinux.org/alpine/v3.23/releases/cloud/nocloud_alpine-${var.os_ver_alpine_3_23}-aarch64-uefi-cloudinit-r0.qcow2"
  alpine_3_23_cloudimg_checksum_aarch64 = "file:https://dl-cdn.alpinelinux.org/alpine/v3.23/releases/cloud/nocloud_alpine-${var.os_ver_alpine_3_23}-aarch64-uefi-cloudinit-r0.qcow2.sha512"

  alpine_3_24_cloudimg_url_x86_64       = "https://dl-cdn.alpinelinux.org/alpine/v3.24/releases/cloud/alpine-${var.os_ver_alpine_3_24}-x86_64-cloudinit-r0.qcow2"
  alpine_3_24_cloudimg_checksum_x86_64  = "file:https://dl-cdn.alpinelinux.org/alpine/v3.24/releases/cloud/alpine-${var.os_ver_alpine_3_24}-x86_64-cloudinit-r0.qcow2.sha512"
  alpine_3_24_cloudimg_url_aarch64      = "https://dl-cdn.alpinelinux.org/alpine/v3.24/releases/cloud/alpine-${var.os_ver_alpine_3_24}-aarch64-cloudinit-r0.qcow2"
  alpine_3_24_cloudimg_checksum_aarch64 = "file:https://dl-cdn.alpinelinux.org/alpine/v3.24/releases/cloud/alpine-${var.os_ver_alpine_3_24}-aarch64-cloudinit-r0.qcow2.sha512"

  alpine_3_25_cloudimg_url_x86_64       = "https://dl-cdn.alpinelinux.org/alpine/v3.25/releases/cloud/alpine-${var.os_ver_alpine_3_25}-x86_64-cloudinit-r0.qcow2"
  alpine_3_25_cloudimg_checksum_x86_64  = "file:https://dl-cdn.alpinelinux.org/alpine/v3.25/releases/cloud/alpine-${var.os_ver_alpine_3_25}-x86_64-cloudinit-r0.qcow2.sha512"
  alpine_3_25_cloudimg_url_aarch64      = "https://dl-cdn.alpinelinux.org/alpine/v3.25/releases/cloud/alpine-${var.os_ver_alpine_3_25}-aarch64-cloudinit-r0.qcow2"
  alpine_3_25_cloudimg_checksum_aarch64 = "file:https://dl-cdn.alpinelinux.org/alpine/v3.25/releases/cloud/alpine-${var.os_ver_alpine_3_25}-aarch64-cloudinit-r0.qcow2.sha512"
}

# Alpine NoCloud seed. Omits network-config so Alpine's eni renderer falls back
# cleanly to DHCP on the first NIC; enables root SSH login during build via a
# drop-in removed by cleanup_vm.
locals {
  alpine_cloudimg_seed = {
    "meta-data" = <<-EOF
      instance-id: packer-alpine-cloudimg
      local-hostname: alpine
    EOF
    "user-data" = <<-EOF
      #cloud-config
      disable_root: false
      chpasswd:
        expire: false
        list: |
          root:${var.gencloud_ssh_password}
      write_files:
        - path: /etc/ssh/sshd_config.d/00-packer-root-login.conf
          content: |
            PermitRootLogin yes
            PasswordAuthentication yes
      runcmd:
        - [ sh, -c, "grep -qE '^Include[[:space:]]+/etc/ssh/sshd_config\\.d/\\*\\.conf' /etc/ssh/sshd_config || sed -i '1i Include /etc/ssh/sshd_config.d/*.conf' /etc/ssh/sshd_config" ]
        - [ rc-service, sshd, restart ]
    EOF
  }
}

# FreeBSD versions

variable "os_ver_freebsd_14" {
  description = "FreeBSD 14 version"

  type    = string
  default = "14.5"
}

variable "os_ver_freebsd_15" {
  description = "FreeBSD 15 version"

  type    = string
  default = "15.1"
}

# FreeBSD BASIC-CLOUDINIT VM image URLs and checksums
# Architecture mapping: Packer uses x86_64/aarch64; FreeBSD uses amd64 and
# arm64-aarch64 (in the aarch64 directory). Packer's go-getter automatically
# verifies the checksum of the .qcow2.xz archive and decompresses it.

locals {
  freebsd_14_cloudimg_url_x86_64       = "https://download.freebsd.org/releases/VM-IMAGES/${var.os_ver_freebsd_14}-RELEASE/amd64/Latest/FreeBSD-${var.os_ver_freebsd_14}-RELEASE-amd64-BASIC-CLOUDINIT-ufs.qcow2.xz"
  freebsd_14_cloudimg_checksum_x86_64  = "file:https://download.freebsd.org/releases/VM-IMAGES/${var.os_ver_freebsd_14}-RELEASE/amd64/Latest/CHECKSUM.SHA256"
  freebsd_14_cloudimg_url_aarch64      = "https://download.freebsd.org/releases/VM-IMAGES/${var.os_ver_freebsd_14}-RELEASE/aarch64/Latest/FreeBSD-${var.os_ver_freebsd_14}-RELEASE-arm64-aarch64-BASIC-CLOUDINIT-ufs.qcow2.xz"
  freebsd_14_cloudimg_checksum_aarch64 = "file:https://download.freebsd.org/releases/VM-IMAGES/${var.os_ver_freebsd_14}-RELEASE/aarch64/Latest/CHECKSUM.SHA256"

  freebsd_15_cloudimg_url_x86_64       = "https://download.freebsd.org/releases/VM-IMAGES/${var.os_ver_freebsd_15}-RELEASE/amd64/Latest/FreeBSD-${var.os_ver_freebsd_15}-RELEASE-amd64-BASIC-CLOUDINIT-ufs.qcow2.xz"
  freebsd_15_cloudimg_checksum_x86_64  = "file:https://download.freebsd.org/releases/VM-IMAGES/${var.os_ver_freebsd_15}-RELEASE/amd64/Latest/CHECKSUM.SHA256"
  freebsd_15_cloudimg_url_aarch64      = "https://download.freebsd.org/releases/VM-IMAGES/${var.os_ver_freebsd_15}-RELEASE/aarch64/Latest/FreeBSD-${var.os_ver_freebsd_15}-RELEASE-arm64-aarch64-BASIC-CLOUDINIT-ufs.qcow2.xz"
  freebsd_15_cloudimg_checksum_aarch64 = "file:https://download.freebsd.org/releases/VM-IMAGES/${var.os_ver_freebsd_15}-RELEASE/aarch64/Latest/CHECKSUM.SHA256"
}

# FreeBSD NoCloud seed for nuageinit. Uses a POSIX shell script user-data so it
# works identically across FreeBSD 14.x and 15.x nuageinit implementations
# (nuageinit executes #!/bin/sh user-data at rc.local time after DHCP is up).
# cleanup_vm restores /etc/ssh/sshd_config from sshd_config.packer-orig,
# removes the temporary default freebsd user, and recreates /firstboot.
locals {
  freebsd_cloudimg_seed = {
    "meta-data" = <<-EOF
      instance-id: packer-freebsd-cloudimg
      local-hostname: freebsd
    EOF
    "user-data" = <<-EOF
      #!/bin/sh
      set -e
      printf '%s\n' '${var.gencloud_ssh_password}' | pw usermod root -h 0
      if [ ! -f /etc/ssh/sshd_config.packer-orig ]; then
        cp -p /etc/ssh/sshd_config /etc/ssh/sshd_config.packer-orig
      fi
      {
        printf '# Temporary Packer build override (reverted by cleanup_vm)\n'
        printf 'PermitRootLogin yes\n'
        printf 'PasswordAuthentication yes\n'
        cat /etc/ssh/sshd_config.packer-orig
      } > /etc/ssh/sshd_config
      service sshd restart || service sshd onestart
    EOF
  }
}
