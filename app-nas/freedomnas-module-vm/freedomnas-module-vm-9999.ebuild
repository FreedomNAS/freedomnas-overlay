# Copyright 2026 FreedomNAS Team
# Distributed under the terms of the GNU General Public License v2 or later

EAPI=8

DESCRIPTION="FreedomNAS virtual machines: libvirt with QEMU/KVM on ZFS volumes"
HOMEPAGE="https://github.com/FreedomNAS/freedomnas-vm"

if [[ ${PV} == 9999 ]]; then
	inherit git-r3
	EGIT_REPO_URI="https://github.com/FreedomNAS/freedomnas-vm.git"
	EGIT_BRANCH="dev"
else
	SRC_URI="https://github.com/FreedomNAS/freedomnas-vm/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz"
	S="${WORKDIR}/freedomnas-vm-${PV}"
	KEYWORDS="~amd64"
fi

LICENSE="MPL-2.0"
SLOT="0"

# A community module: freedomnas-core loads it from /usr/lib/freedomnas/modules
# and merges its profile fragment from /usr/lib/freedomnas/profiles.
# It brings the hypervisor its Gentoo profile sets up.
RDEPEND="
	>=app-nas/freedomnas-core-0.9.13
	>=app-nas/freedomnas-webui-0.9.13
	app-emulation/qemu
	app-emulation/libvirt
	sys-firmware/edk2-bin
	net-dns/dnsmasq
"

src_install() {
	insinto /usr/lib/freedomnas/modules
	doins -r modules/vm
	insinto /usr/lib/freedomnas/profiles
	doins -r profiles/vm
	dodoc README.md
}
