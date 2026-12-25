#!/bin/sh
echo "uid=$(id -u) gid=$(id -g) HOME=$HOME TMPDIR=${TMPDIR:-unset} umask=$(umask)"
ls -ldn "$GITHUB_STEP_SUMMARY" "$GITHUB_OUTPUT" "$(dirname "$GITHUB_STEP_SUMMARY")" "$GITHUB_WORKSPACE" "$GITHUB_EVENT_PATH" "$HOME" /tmp
try() { name=$1; shift; if out=$("$@" 2>&1); then echo "RESULT ok   $name"; else echo "RESULT FAIL $name: $(echo "$out" | tail -1)"; fi; }
try "write step summary" sh -c 'echo "written by uid $(id -u)" >> "$GITHUB_STEP_SUMMARY"'
try "write step output" sh -c 'echo "uid=$(id -u)" >> "$GITHUB_OUTPUT"'
try "read event file" sh -c 'head -c 1 "$GITHUB_EVENT_PATH"'
try "write workspace" sh -c 'echo x > "$GITHUB_WORKSPACE/probe-$(id -u)"'
try "write HOME" sh -c 'echo x > "$HOME/probe-$(id -u)"'
try "clone into temp dir" sh -c 'd=$(mktemp -d) && git clone -q --depth 1 https://github.com/zendern/priskinator "$d/r" && git -C "$d/r" log -1 --format=%H'
exit 0
