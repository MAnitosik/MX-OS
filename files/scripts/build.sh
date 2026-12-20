#!/usr/bin/env bash

set -xeuo pipefail

dnf5 -y config-manager addrepo --from-repofile=https://negativo17.org/repos/fedora-multimedia.repo
dnf5 -y copr enable ublue-os/packages
dnf5 -y copr enable ublue-os/staging
# dnf config-manager addrepo --from-repofile=https://negativo17.org/repos/fedora-nvidia.repo

dnf5 -y install dnf-plugins-core
dnf5 -y install --nogpgcheck --repofrompath 'terra,https://repos.fyralabs.com/terra$releasever' terra-gpg-keys terra-release terra-release-extras terra-release-mesa # terra-release-nvidia # terra-release-multimedia
dnf5 -y copr enable ryanabx/cosmic-epoch
dnf5 -y config-manager addrepo --from-repofile=https://brave-browser-rpm-release.s3.brave.com/brave-browser.repo
dnf5 -y copr enable bieszczaders/kernel-cachyos-lto
dnf5 -y copr enable bieszczaders/kernel-cachyos-addons
dnf5 -y --refresh --allow-vendor-change makecache
dnf5 -y --refresh --allow-vendor-change distro-sync --allowerasing

dnf5 -y --allow-vendor-change install --allowerasing cosmic-desktop

dnf5 -y install fuse
dnf5 -y install python3-uv
dnf5 -y install rust cargo
dnf5 -y install gcc clang

dnf5 -y install brave-origin

dnf5 -y install fastfetch micro zed git desktop-plus-bin lact obs-studio mediawriter gnome-boxes

# dnf5 -y install steam faugus-launcher protonplus
# dnf5 -y install "https://github.com/hydralauncher/hydra/releases/download/v4.4.3/hydralauncher-4.4.3.x86_64.rpm" # piracy

export OLD_HOME=$HOME
export HOME=/tmp/amneziavpn
mkdir -pv "$HOME"
wget -O /tmp/amneziavpn/AmneziaVPN.run https://github.com/amnezia-vpn/amnezia-client/releases/download/5.1.1.10/AmneziaVPN_5.1.1.10_linux_x64.run
chmod -v +x /tmp/amneziavpn/AmneziaVPN.run
QT_QPA_PLATFORM=offscreen /tmp/amneziavpn/AmneziaVPN.run --accept-licenses --default-answer --confirm-command install
rm -rfv /tmp/amneziavpn/AmneziaVPN.run "$HOME"
ln -sfv /opt/AmneziaVPN/bin/AmneziaVPN /usr/bin/AmneziaVPN
ln -sfv /opt/AmneziaVPN/bin/AmneziaVPN /usr/sbin/AmneziaVPN
export HOME=$OLD_HOME
export -n OLD_HOME
unset OLD_HOME

dnf5 -y install v2ray-geoip v2ray-domain-list-community
dnf5 -y install v2raya

dnf5 -y --allow-vendor-change remove kernel kernel-core kernel-modules kernel-modules-core kernel-modules-extra
dnf5 -y --allow-vendor-change install --allowerasing --from-repo=copr:copr.fedorainfracloud.org:bieszczaders:kernel-cachyos-lto kernel-cachyos-lto kernel-cachyos-lto-devel-matched

dnf5 -y --allow-vendor-change do --allowerasing --from-repo=copr:copr.fedorainfracloud.org:bieszczaders:kernel-cachyos-addons --action=remove zram-generator-defaults systemd-oomd-defaults --action=install cachyos-settings
dnf5 -y --allow-vendor-change install --allowerasing --from-repo=copr:copr.fedorainfracloud.org:bieszczaders:kernel-cachyos-addons scx-scheds scx-tools
dnf5 -y --allow-vendor-change install --allowerasing --from-repo=copr:copr.fedorainfracloud.org:bieszczaders:kernel-cachyos-addons ananicy-cpp

# dnf5 -y install ... # Nvidia drivers

# a workaround for building ISO
mkdir -pv /usr/lib/bootupd/updates
cp -rv /usr/lib/efi/*/*/* /usr/lib/bootupd/updates

dnf5 -y remove firefox
dnf5 -y autoremove
dnf5 -y clean all
rm -rfv /etc/.gitkeep /usr/.gitkeep

mkdir -pv /usr/share/rescue-nerd
wget -O /usr/share/rescue-nerd/ventoy.tar.gz https://github.com/ventoy/Ventoy/releases/download/v1.1.19/ventoy-1.1.19-linux.tar.gz
wget -O /usr/share/rescue-nerd/main.zip https://github.com/igareck/vpn-configs-for-russia/archive/refs/heads/main.zip

systemctl enable cosmic-greeter
systemctl enable lactd
systemctl enable AmneziaVPN
systemctl enable v2raya
systemctl enable scx_loader
systemctl enable ananicy-cpp

# add zapret2, add proper comments to everything, add nvidia image, consider configuring hybrid graphics
# https://github.com/actions/delete-package-versions, https://gitlab.com/rakuos/packages/rakuos/rakuos-forge
