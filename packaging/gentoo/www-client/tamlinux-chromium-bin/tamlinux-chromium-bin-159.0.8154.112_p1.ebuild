# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit desktop xdg

MY_PV="${PV/_p/-}"
MY_P="ungoogled-chromium-${MY_PV}-x86_64_linux"

DESCRIPTION="Ungoogled Chromium binary with native Wayland Ozone for Tamlinux on Gentoo"
HOMEPAGE="https://github.com/ungoogled-software/ungoogled-chromium-portablelinux"
SRC_URI="https://github.com/ungoogled-software/ungoogled-chromium-portablelinux/releases/download/${MY_PV}/${MY_P}.tar.xz"
S="${WORKDIR}/${MY_P}"

LICENSE="BSD"
SLOT="0"
KEYWORDS="amd64"
RESTRICT="mirror strip"

RDEPEND="
	app-accessibility/at-spi2-core
	dev-libs/expat
	dev-libs/glib:2
	dev-libs/nspr
	dev-libs/nss
	media-libs/alsa-lib
	media-libs/mesa
	net-print/cups
	sys-apps/dbus
	virtual/udev
	x11-libs/cairo
	x11-libs/libX11
	x11-libs/libXcomposite
	x11-libs/libXdamage
	x11-libs/libXext
	x11-libs/libXfixes
	x11-libs/libXrandr
	x11-libs/libxcb
	x11-libs/libxkbcommon
	x11-libs/pango
	!www-client/chromium
"

QA_PREBUILT="*"

src_install() {
	local dest="/opt/tamlinux-chromium"

	insinto "${dest}"
	doins -r .
	fperms 0755 "${dest}/chrome" "${dest}/chrome_crashpad_handler" "${dest}/chromedriver"

	# Remove unused Qt shims and upstream self-mutating wrapper.
	rm -f "${ED}${dest}/chrome-wrapper" "${ED}${dest}/libqt5_shim.so" "${ED}${dest}/libqt6_shim.so" || die

	newbin "${FILESDIR}/chromium-wrapper" chromium

	newicon -s 48 product_logo_48.png chromium.png
	domenu "${FILESDIR}/chromium.desktop"
}
