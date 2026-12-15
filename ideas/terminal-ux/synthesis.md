# Designing for the first minute in a terminal

Reviewed 2026-12-15. This review compares published guidance and the
Tamlinux command and shell sources. No external code was imported.

## Help someone do one thing

A text prompt offers few clues about what is possible. Start with names
people can recognize, put a short command beside each task, and let the
user act before asking them to learn the interface. Welcome offers a
tour, Go offers actions, and help leaves examples in scrollback.

In the old 40 by 12 console layout the banner and headings left room for
only two actions. The exit hint was clipped. At 80 by 24, five assistants
were visible while power diagnostics were on another page. Reserve space
for activation and exit first. Use one line per activity and preview the
command for the selection. Keep short, stable paths for repeat users.

## Adopted in tam command 0.86.0 and Guide 0.164.0

- [Recognition and recall](https://www.nngroup.com/articles/recognition-and-recall/)
  supports showing named tasks. Use Files and Editor, with verbs such as
  browse and write in search. Keep commands visible as people learn.
- [CLI Guidelines](https://clig.dev/) recommends examples first, plain
  output for pipes and recovery advice. Start with everyday examples.
  Keep detailed reference under verbose help. See [GitHub CLI](gh.md).
- [Menu keyboard conventions](https://www.w3.org/WAI/ARIA/apg/patterns/menubar/)
  inform movement, activation and return to the caller. These are useful
  interaction patterns from the web, not terminal accessibility certification.
- [Use of color](https://www.w3.org/WAI/WCAG22/Understanding/use-of-color.html)
  and [NO_COLOR](https://no-color.org/) support redundant cues. Mark
  selection with a printable character even when highlighting is available.
- [fzf](fzf.md) illustrates filtering and preview. Keep task order stable.
  Wait for an explicit action even with one result. Avoid running a preview
  command on each keystroke.
- Protect existing [Bash](https://man.archlinux.org/man/bash.1.en) help
  patterns and [Go](https://pkg.go.dev/cmd/go) arguments. Keep command
  bypasses and limit shortcuts to interactive shells.

## Verify with people

Ask a first-time user to write a note, find a shell lesson and return to
the prompt without hints. Record time to first action, wrong turns, and
whether they can repeat the task. Repeat on a console and a desktop
terminal. Test scrolling, resizing, monochrome and unavailable programs.
Measure time to first output and idle wakeups separately. A quick first
paint alone cannot demonstrate usability or battery savings.
