/* SPDX-License-Identifier: GPL-3.0-or-later
 * Preloaded into Chromium on musl. Since 1.2.6 musl's pwrite calls pwritev2,
 * which Chromium's graphics sandbox answers by killing the process. Use
 * pwrite64 wherever it does the same thing, which is every file not opened
 * with O_APPEND: Linux pwrite64 appends to those, so musl keeps them. */
#define _GNU_SOURCE
#include <dlfcn.h>
#include <errno.h>
#include <fcntl.h>
#include <sys/syscall.h>
#include <unistd.h>

static ssize_t (*musl_pwrite)(int, const void *, size_t, off_t);

__attribute__((constructor)) static void find_musl_pwrite(void)
{
	musl_pwrite = (ssize_t (*)(int, const void *, size_t, off_t))dlsym(RTLD_NEXT, "pwrite");
}

ssize_t pwrite(int fd, const void *buf, size_t size, off_t offset)
{
	int flags = fcntl(fd, F_GETFL);
	if (flags < 0)
		return -1;
	if (!(flags & O_APPEND))
		return syscall(SYS_pwrite64, fd, buf, size, offset);
	if (musl_pwrite)
		return musl_pwrite(fd, buf, size, offset);
	errno = EOPNOTSUPP;
	return -1;
}
