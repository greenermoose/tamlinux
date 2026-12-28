# Start tam-balm at console login

Accepted (2026-12-28). Target: Tamlinux 0.9.3.

After normal sign-in on a local text console, a user can start working
immediately in `tam-balm` with a `tam-clam` prompt. This is the default on
fresh Tamlinux installs and after upgrading to 0.9.3.

## Startup

- Grow already installs a shared login profile on Alpine, Arch, Gentoo and
  Void. Wire the existing `tam-balm` login hook into that profile, adapting
  the Bash-only hook for the rootstocks' standard login shells. Grow owns
  the installed default so a rollback restores the previous behavior.
- Start once per real local login on a kernel VT. Preserve normal startup
  for SSH, root, scripts and graphical terminals. Honor a user opt-out and
  handle an existing `tam-balm` opt-in without launching a second copy.
- Check that both `tam-balm` and `tam-clam` are available before launching.
  Keep the authenticated login shell available underneath. Closing the
  last `tam-clam` terminal returns to that shell.

## Recovery

The current hook leaves a marker after an unclean exit, and a stopped
`tam-balm` can hold the console keyboard. Before enabling the default,
prove that a user at the console can get a working recovery prompt even
when `tam-balm` is stopped or hung. The recovery mechanism needs to work
without a response from `tam-balm` and without SysRq or SSH. Display the
recovery instructions where the user can see them. Report missing programs
or startup failures at the recovery prompt.

## Acceptance

1. Fresh and upgraded VM installs on Alpine, Arch, Gentoo and Void reach
   `tam-clam` inside `tam-balm` after an ordinary console sign-in. Verify
   this with the default account shell on each rootstock.
2. Closing the last terminal, missing either binary, startup failure, a
   killed process and a stopped or hung process each leave a usable path
   to the login shell. A second console login while `tam-balm` owns the
   seat also gives a usable prompt.
3. Confirm user opt-out, pre-existing opt-in, root, SSH and ordinary
   terminal behavior. Verify that rolling back the Grow delivery restores
   the prior startup behavior.
4. Try the recorded build on physical consoles with a recovery path in
   place before making it the default for daily use.
