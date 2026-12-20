// SPDX-License-Identifier: GPL-3.0-or-later
#define _GNU_SOURCE
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <unistd.h>

static void check(const char *s) {
  static const char *const blocked[] = {"ui-toolkit",
                                        "ozone-platform",
                                        "disable-wayland-ime",
                                        "wayland-text-input-version",
                                        "gtk-version",
                                        "no-sandbox",
                                        "disable-setuid-sandbox"};
  if (*s != '-')
    return;
  s++;
  if (*s == '-')
    s++;
  if (!strcmp(s, "ui-toolkit=fallback") ||
      !strcmp(s, "ozone-platform=wayland") ||
      !strcmp(s, "wayland-text-input-version=3"))
    return;
  for (size_t i = 0; i < sizeof blocked / sizeof *blocked; i++)
    if (strcspn(s, "=") == strlen(blocked[i]) &&
        !strncmp(s, blocked[i], strlen(blocked[i]))) {
      fprintf(stderr, "Chromium: conflicting option --%s\n", blocked[i]);
      exit(2);
    }
}
int main(int argc, char **argv) {
  char **args = calloc((size_t)argc + 265, sizeof *args), *path = NULL;
  if (!args)
    return 1;
  int n = 0;
  args[n++] = "/usr/lib/chromium/chromium";
  args[n++] = "--ozone-platform=wayland";
  args[n++] = "--ui-toolkit=fallback";
  args[n++] = "--enable-wayland-ime";
  args[n++] = "--wayland-text-input-version=3";
  const char *cfg = getenv("XDG_CONFIG_HOME"), *home = getenv("HOME");
  if (!cfg || *cfg != '/')
    cfg = NULL;
  if (!cfg && !home)
    return 1;
  if (asprintf(&path, "%s%s/chromium-flags.conf", cfg ? cfg : home,
               cfg ? "" : "/.config") < 0)
    return 1;
  FILE *f = fopen(path, "re");
  if (f) {
    char *line = NULL;
    size_t cap = 0;
    while (getline(&line, &cap, f) >= 0) {
      char *p = line + strspn(line, " \t");
      p[strcspn(p, "\r\n")] = 0;
      if (!*p || *p == '#')
        continue;
      if (*p != '-' || !strcmp(p, "--") || n >= 260) {
        fprintf(stderr, "Invalid Chromium flags file: %s\n", path);
        return 2;
      }
      check(p);
      if (!(args[n++] = strdup(p)))
        return 1;
    }
    if (ferror(f))
      return 1;
    fclose(f);
  }
  for (int i = 1; i < argc; i++) {
    check(argv[i]);
    args[n++] = argv[i];
  }
  unsetenv("NO_CHROME_XDG_PORTAL_FILE_DIALOG");
  execv(args[0], args);
  perror(args[0]);
  return 1;
}
