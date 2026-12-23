/* SPDX-License-Identifier: GPL-3.0-or-later
 * Build check: exit 0 while this libc's pwrite calls pwritev2, so pwrite.c is
 * still needed. A seccomp filter refuses pwritev2, then pwrite is tried. */
#define _GNU_SOURCE
#include <errno.h>
#include <linux/filter.h>
#include <linux/seccomp.h>
#include <stddef.h>
#include <stdio.h>
#include <sys/prctl.h>
#include <sys/syscall.h>
#include <unistd.h>

int main(void)
{
	struct sock_filter code[] = {
		BPF_STMT(BPF_LD | BPF_W | BPF_ABS, offsetof(struct seccomp_data, nr)),
		BPF_JUMP(BPF_JMP | BPF_JEQ | BPF_K, SYS_pwritev2, 0, 1),
		BPF_STMT(BPF_RET | BPF_K, SECCOMP_RET_ERRNO | EPERM),
		BPF_STMT(BPF_RET | BPF_K, SECCOMP_RET_ALLOW),
	};
	struct sock_fprog filter = { sizeof code / sizeof *code, code };
	FILE *file = tmpfile();
	if (!file || prctl(PR_SET_NO_NEW_PRIVS, 1, 0, 0, 0)
			|| prctl(PR_SET_SECCOMP, SECCOMP_MODE_FILTER, &filter)) {
		perror("pwrite probe");
		return 2;
	}
	ssize_t written = pwrite(fileno(file), "x", 1, 0);
	if (written < 0 && errno == EPERM)
		return 0;
	if (written == 1)
		return 1;
	perror("pwrite probe");
	return 2;
}
