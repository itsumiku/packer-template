#!/bin/sh
# Unattended FreeBSD x86_64 GenericCloud installer (Unified BIOS + UEFI on GPT).
# Usage: sh freebsd.gencloud-x86_64.sh <version> <root_password>
set -eu

VER="$1"
ROOT_PW="$2"
MIRROR="https://download.freebsd.org/releases/amd64/${VER}-RELEASE"

if [ -c /dev/da0 ]; then
  DISK="da0"
elif [ -c /dev/vtbd0 ]; then
  DISK="vtbd0"
else
  echo "No target disk found (/dev/da0 or /dev/vtbd0)" >&2
  exit 1
fi

gpart destroy -F "$DISK" 2>/dev/null || true
gpart create -s gpt "$DISK"
gpart add -t freebsd-boot -s 512k -a 4k -l gptboot0 "$DISK"
gpart add -t efi -s 200M -a 4k -l efiboot0 "$DISK"
gpart add -t freebsd-ufs -a 4k -l rootfs "$DISK"

newfs_msdos -F 32 -c 1 "/dev/${DISK}p2"
newfs -U -t "/dev/${DISK}p3"

mount "/dev/${DISK}p3" /mnt
mkdir -p /mnt/boot/efi
mount -t msdosfs "/dev/${DISK}p2" /mnt/boot/efi

# Stream only base.txz + kernel.txz (omits debug symbols, tests, and lib32)
fetch -o - "${MIRROR}/base.txz" | tar -xJf - -C /mnt
fetch -o - "${MIRROR}/kernel.txz" | tar -xJf - -C /mnt

# Install BIOS + UEFI bootloaders
gpart bootcode -b /mnt/boot/pmbr -p /mnt/boot/gptboot -i 1 "$DISK"
mkdir -p /mnt/boot/efi/EFI/BOOT /mnt/boot/efi/EFI/freebsd
cp /mnt/boot/loader.efi /mnt/boot/efi/EFI/BOOT/BOOTX64.EFI
cp /mnt/boot/loader.efi /mnt/boot/efi/EFI/freebsd/loader.efi
efibootmgr --create --activate --label "FreeBSD" --loader "/mnt/boot/efi/EFI/freebsd/loader.efi" >/dev/null 2>&1 || true

cat <<'EOF' > /mnt/etc/fstab
/dev/gpt/rootfs   /         ufs     rw  1 1
/dev/gpt/efiboot0 /boot/efi msdosfs rw  2 2
EOF

cat <<'EOF' > /mnt/etc/rc.conf
dumpdev="AUTO"
ifconfig_DEFAULT="SYNCDHCP accept_rtadv"
growfs_enable="YES"
nuageinit_enable="YES"
sshd_enable="YES"
sshd_rsa_enable="NO"
EOF

cat <<'EOF' > /mnt/boot/loader.conf
autoboot_delay="-1"
beastie_disable="YES"
loader_logo="none"
console="comconsole,vidconsole"
EOF

printf '%s\n' "$ROOT_PW" | pw -R /mnt usermod root -h 0
cp -p /mnt/etc/ssh/sshd_config /mnt/etc/ssh/sshd_config.packer-orig
{
  printf '# Temporary Packer build override (reverted by cleanup_vm)\n'
  printf 'PermitRootLogin yes\n'
  printf 'PasswordAuthentication yes\n'
  cat /mnt/etc/ssh/sshd_config.packer-orig
} > /mnt/etc/ssh/sshd_config

sync
umount /mnt/boot/efi
umount /mnt

for cd in /dev/cd*; do
  [ -c "$cd" ] && cdcontrol -f "$cd" eject 2>/dev/null || true
done

reboot
