#!/bin/sh
# Import the project first so a fresh checkout has its global GDScript class cache.
set -eu
cd "$(dirname "$0")/.."
log=$(mktemp)
trap 'rm -f "$log"' EXIT
run_godot() {
    if ! "${GODOT:-godot}" --headless "$@" >"$log" 2>&1 || grep -q 'ERROR:' "$log"; then
        cat "$log" >&2
        exit 1
    fi
}
run_godot --import
run_godot --script tests/verify.gd
cat "$log"
grep -Eq '^[0-9]+ checks, 0 failures$' "$log"
run_godot res://laboratory.tscn -- --seed=1
cat "$log"
grep -q '^Outcome: victory' "$log"
run_godot --quit-after 4
run_godot --script tests/room.gd
cat "$log"
grep -Eq '^[0-9]+ room checks, 0 failures$' "$log"
run_godot --script tests/traversal.gd
cat "$log"
grep -Eq '^[0-9]+ traversal checks, 0 failures$' "$log"
run_godot --script tests/touch.gd
cat "$log"
grep -Eq '^[0-9]+ touch checks, 0 failures$' "$log"
run_godot --script tests/layout.gd
