# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit toolchain-funcs udev

DESCRIPTION="Program to read and control device brightness"
HOMEPAGE="https://github.com/Hummer12007/brightnessctl"
SRC_URI="https://github.com/Hummer12007/brightnessctl/archive/refs/tags/${PV}.tar.gz -> ${P}.tar.gz"

LICENSE="MIT"
SLOT="0"
KEYWORDS="amd64"

RDEPEND="virtual/udev"
BDEPEND="virtual/pkgconfig"

src_compile() {
	emake CC="$(tc-getCC)" \
		INSTALL_UDEV_RULES=1 UDEVDIR="$(get_udevdir)/rules.d" brightnessctl brightnessctl.1
}

src_install() {
	emake DESTDIR="${D}" PREFIX="${EPREFIX}/usr" \
		INSTALL_UDEV_RULES=1 UDEVDIR="$(get_udevdir)/rules.d" install
	einstalldocs
}

pkg_postinst() {
	udev_reload
}

pkg_postrm() {
	udev_reload
}
