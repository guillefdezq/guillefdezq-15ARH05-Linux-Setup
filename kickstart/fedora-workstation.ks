# Fedora Workstation 44/45 Kickstart template.
# Read kickstart/README.md before using this file: three placeholders must be replaced.
# WARNING: clearpart --all destroys all partitions on the selected disk.

text
lang en_US.UTF-8
keyboard --vckeymap=es --xlayouts='es'
timezone Europe/Madrid --utc

# The root account is locked. Set the initial wheel user below.
rootpw --lock
user --name=REPLACE_USERNAME --groups=wheel --iscrypted --password=REPLACE_SHA512_PASSWORD_HASH

# Replace REPLACE_DISK with the target device, for example vda or nvme0n1.
ignoredisk --only-use=REPLACE_DISK
clearpart --all --initlabel
autopart --type=btrfs

selinux --enforcing
firewall --enabled
firstboot --enable

# Fedora 45: replace /releases/44/ with /releases/45/ in this URL.
url --url=https://download.fedoraproject.org/pub/fedora/linux/releases/44/Everything/x86_64/os/

%packages
@core
@workstation-product-environment
@multimedia
curl
git
htop
btop
vim
wget
libheif-tools
%end

%post --erroronfail
# Keep the system updated after installation.
dnf -y update

# Optional NVIDIA setup for the GTX 1650 described in issue #1.
# Enable RPM Fusion only on systems with supported NVIDIA hardware, then uncomment:
#
# dnf -y install \
#   https://download1.rpmfusion.org/free/fedora/rpmfusion-free-release-$(rpm -E %fedora).noarch.rpm \
#   https://download1.rpmfusion.org/nonfree/fedora/rpmfusion-nonfree-release-$(rpm -E %fedora).noarch.rpm
# dnf -y install akmod-nvidia xorg-x11-drv-nvidia-cuda libva-nvidia-driver vdpauinfo
#
# Verify after the first reboot with:
#   uname -r
#   nvidia-smi

# Optional LaTeX environment from issue #1 (large download):
# dnf -y install texlive-scheme-medium texlive-collection-latexextra \
#   texlive-collection-pictures texlive-collection-bibtexextra \
#   texlive-collection-langspanish texlive-collection-fontsrecommended \
#   latexmk biber
%end
