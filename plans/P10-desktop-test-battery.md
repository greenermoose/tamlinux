# P10 · Desktop Test Battery

Northern Torch runs the installed `tam-desktop-test` against the native
`tam-pane` and `tam-dock` session. The battery uses compositor IPC, the
native menu, and disposable windows. It writes a report with machine
assertions for the chosen phases.

| Phase | Check |
| --- | --- |
| 0 | Capture tag views and focused window. |
| 1 | Open and close the native Start menu. |
| 2 | Enter a vacant staging tag. |
| 3 | Map the keybinding explorer. |
| 4 | Open a disposable file in the terminal editor and round-trip the native primary selection. |
| 5 | Focus two test terminals and close them by compositor window ID. |
| 6 | Restore the initial tag view, focus, and primary selection. |

Use `--dry-run` to plan without contacting the desktop and `--stop` or
Meta + Shift + Escape to stop at the next checkpoint. Cleanup targets the
battery's own processes. Unsupported primary selection formats are left
intact and the clipboard check fails with a reason.

Record physical pointer input, Chromium and Cursor drag behavior,
display hotplug, and suspend/resume in the
[Northern Torch hardware trial](P33-northern-torch.md).
