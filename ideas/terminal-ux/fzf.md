# fzf

Documentation review of the [fzf manual](https://man.archlinux.org/man/fzf.1.en).
A Go terminal selector (MIT), broader than a desktop activity list.
Source size was not measured.

Adopt in tam 0.86.0 — filter as the user types and show what is selected.
Keep the catalog order as in unsorted mode so familiar choices stay put.

Reject automatic acceptance of a single match. A search can narrow to
one program before the user finishes typing. Use the catalog for previews
to avoid launching processes during navigation.
