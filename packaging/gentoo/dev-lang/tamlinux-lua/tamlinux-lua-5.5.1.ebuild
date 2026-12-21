# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit toolchain-funcs

DESCRIPTION="Stock Lua 5.5 for bootstrapping Tamlinux alongside Gentoo Lua"
HOMEPAGE="https://www.lua.org/"
SRC_URI="https://www.lua.org/ftp/lua-${PV}.tar.gz"
S="${WORKDIR}/lua-${PV}/src"

LICENSE="MIT"
SLOT="5.5"
KEYWORDS="amd64"
RDEPEND="!dev-lang/lua:5.5"

src_prepare() {
	default
	# Include system modules even when the interpreter ignores its environment.
	sed -i '/^#define LUA_ROOT/s|/usr/local/|/usr/|' luaconf.h || die
}

src_compile() {
	emake CC="$(tc-getCC)" AR="$(tc-getAR) rcu" RANLIB="$(tc-getRANLIB)" \
		CFLAGS="${CPPFLAGS} ${CFLAGS} -fPIC -DLUA_USE_LINUX" \
		LDFLAGS="${LDFLAGS} -Wl,-E" LIBS="-lm -ldl" all
	$(tc-getCC) ${CFLAGS} ${LDFLAGS} -shared -Wl,-soname,liblua5.5.so.0 \
		-o liblua5.5.so.0 -Wl,--whole-archive liblua.a -Wl,--no-whole-archive -lm -ldl || die
}

src_install() {
	newbin lua lua5.5
	newbin luac luac5.5
	insinto /usr/include/lua5.5
	doins lua.h lualib.h lauxlib.h luaconf.h lua.hpp
	newlib.a liblua.a liblua5.5.a
	dolib.so liblua5.5.so.0
	dosym liblua5.5.so.0 "/usr/$(get_libdir)/liblua5.5.so"

	cat > lua5.5.pc <<-PC || die
	Name: Lua
	Description: Lua language engine
	Version: ${PV}
	Libs: -L${EPREFIX}/usr/$(get_libdir) -llua5.5
	Libs.private: -lm -ldl
	Cflags: -I${EPREFIX}/usr/include/lua5.5
	PC
	insinto "/usr/$(get_libdir)/pkgconfig"
	doins lua5.5.pc
}
