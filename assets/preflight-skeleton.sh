#!/usr/bin/env bash
# Preflight skeleton (principle P1): three checks before a test.
# Copy it into the project and fill in the three check_* functions: here they are placeholders that
# check nothing. The commented examples are for a web service; adapt them to your environment.
#
# Two modes:
#   warn (default)             prints the warnings to stdout and exits 0: the test starts anyway.
#   block (PREFLIGHT_BLOCK=1)  writes the warnings to stderr and exits 2: the test doesn't start.
# Start by warning. Move to blocking after a period without false positives: a block that gets it
# wrong teaches people to bypass it, and from then on it no longer protects anything.
#
# The simplest way to make it trigger by itself: put it in front of the test command
# (e.g. "pretest": "bash preflight.sh" in package.json, or a target `test` depends on).
# Other ways to hook it up: references/harness.md.
set -u

warnings=()
warn() { warnings+=("$1"); }

# (a) Is the instance about to run the one of the copy you changed?
check_instance() {
  # Example: was the listening server started from this folder?
  #   pid=$(lsof -ti tcp:3000 | head -n 1)
  #   [ -n "$pid" ] || { warn "no server listening on port 3000"; return; }
  #   [ "$(lsof -a -p "$pid" -d cwd -Fn | sed -n 's/^n//p')" = "$PWD" ] \
  #     || warn "the server on port 3000 was not started from $PWD"
  :
}

# (b) Is the compilation or build finished and up to date?
check_build() {
  # Example: is there a source newer than the artifact?
  #   [ -f dist/app.js ] || { warn "dist/app.js doesn't exist: never built"; return; }
  #   [ -z "$(find src -newer dist/app.js -print -quit)" ] \
  #     || warn "src/ is newer than dist/app.js: build out of date"
  :
}

# (c) Is the open artifact (configuration, profile, database) the expected one?
check_target() {
  # Example: does the active configuration point to the test environment?
  #   grep -q '^APP_ENV=test$' .env || warn ".env doesn't point to the test environment"
  :
}

check_instance
check_build
check_target

if [ "${#warnings[@]}" -eq 0 ]; then
  exit 0
fi
if [ "${PREFLIGHT_BLOCK:-0}" = "1" ]; then
  printf '[preflight] %s\n' "${warnings[@]}" >&2
  exit 2
fi
printf '[preflight] %s\n' "${warnings[@]}"
exit 0
