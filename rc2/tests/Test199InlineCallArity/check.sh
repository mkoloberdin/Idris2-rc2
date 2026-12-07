#!/usr/bin/env bash
# Post-compile check run by verify.sh (see its "Per-test checks"
# comment); by hand: ./Test199InlineCallArity/check.sh build Test199InlineCallArity
#
# The same modules built with `--inc rc2` (rc2/doc/incremental-compile.md, "Calls of the
# wrong arity"): upstream gives `two`'s call of `local` one argument for two parameters. Each
# module must compile to C and its object (a failed one falls back to a whole-program build,
# which would hide it), and the program must print what the whole-program build does.
set -u
TMP="$1"
name="$2"
pass() { echo "PASS  $name ($1)"; }
fail() { echo "FAIL  $name ($1)"; }

here="$(cd "$(dirname "$0")" && pwd)"
rc2="$here/../../build/exec/idris2-rc2"
work="$TMP/${name}_inc"
rm -rf "$work" && mkdir -p "$work/$name"
cp "$here"/Hidden.idr "$here"/Provider.idr "$here"/Tiny.idr "$work/$name/"
cp "$here"/IncMain.idr "$work/"
if ! ( cd "$work" && "$rc2" --cg rc2 --inc rc2 --no-prelude IncMain.idr -o inc ) > "$work/inc.log" 2>&1; then
    fail "incremental build failed, see $work/inc.log"
elif grep -q 'error:' "$work/inc.log" || [ -z "$(find "$work/build" -name Tiny.o)" ]; then
    fail "a module did not compile incrementally, see $work/inc.log"
elif [ "$("$work/build/exec/inc")" = "86" ]; then
    pass "incremental build: the calls of the wrong arity run"
else
    fail "incremental build: the output differs ($work/build/exec/inc)"
fi
