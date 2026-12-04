# Oracle Linux 8 kickstart file for Cloud-init included and OpenStack compatible Generic Cloud images with unified (BIOS+UEFI) boot on x86_64

url --url https://yum.oracle.com/repo/OracleLinux/OL8/baseos/latest/x86_64/
repo --name=AppStream --baseurl=https://yum.oracle.com/repo/OracleLinux/OL8/appstream/x86_64/

text
skipx
eula --agreed
firstboot --disabled
lang en_US.UTF-8
keyboard us
timezone UTC --isUtc
network --bootproto=dhcp
firewall --disabled
services --disabled="kdump" --enabled="chronyd,rsyslog,sshd"
selinux --enforcing

bootloader --timeout=0 --location=mbr --append="console=tty0 console=ttyS0,115200n8 no_timer_check net.ifnames=0"

%pre --erroronfail
fstype=xfs
for param in $(cat /proc/cmdline); do
  case $param in
    fstype=*) fstype=${param#fstype=} ;;
  esac
done

parted -s -a optimal /dev/sda -- mklabel gpt
parted -s -a optimal /dev/sda -- mkpart biosboot 1MiB 2MiB set 1 bios_grub on
parted -s -a optimal /dev/sda -- mkpart '"EFI System Partition"' fat32 2MiB 202MiB set 2 esp on
parted -s -a optimal /dev/sda -- mkpart boot $fstype 202MiB 1226MiB
parted -s -a optimal /dev/sda -- mkpart root $fstype 1226MiB 100%

cat > /tmp/partitions.ks <<EOF
part biosboot --fstype=biosboot --onpart=sda1
part /boot/efi --fstype=efi --onpart=sda2
part /boot --fstype=$fstype --onpart=sda3
part / --fstype=$fstype --onpart=sda4
EOF
%end

%include /tmp/partitions.ks

rootpw --plaintext packer

reboot --eject

%packages --exclude-weakdeps --inst-langs=en
python3
@core
kernel
chrony
rsyslog
grub2-pc
pciutils
tar
# Packages the image's Ansible provisioning also installs with dnf:
# preinstalled here so they always come from the same repositories the
# OS is installed from (as in the AlmaLinux kickstarts).
dracut-config-generic
cloud-utils-growpart
jq
nfs-utils
qemu-guest-agent
rsync
tcpdump
tuned
-*firmware
-kernel-uek*
-dracut-config-rescue
-firewalld
-biosdevname
-open-vm-tools
-plymouth
-dnf-plugin-spacewalk
-rhn*
-iprutils
%end

# disable kdump service
%addon com_redhat_kdump --disable
%end

%post --erroronfail

EX_NOINPUT=66

root_disk=$(grub2-probe --target=disk /boot/grub2)

if [[ "$root_disk" =~ ^"/dev/" ]]; then
    grub2-install --target=i386-pc "$root_disk"
else
    exit "$EX_NOINPUT"
fi

%end
