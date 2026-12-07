#!/usr/bin/env bash
# Post-compile check run by verify.sh (see its "Per-test checks"
# comment); by hand: ./Test198InlineCallArity/check.sh build Test198InlineCallArity
#
# A named call with one actual for a two-formal callee reaches the
# inliner's splice path only under incremental compilation (--inc rc2,
# per-module lowering); the whole-program build above absorbs it. This
# check rebuilds the same modules as tiny.ipkg with --inc rc2 and
# asserts on the dumped RCExpr. On master LateInline splices the short
# call, copying an unsupplied formal into the caller (the C compiler
# then reports an undeclared variable). With the arity guard the call
# survives in place, with its original single actual. The package's C
# compilation still fails on both builds (fixing the incoming call is a
# producer-side fix); the dump is written before C generation, so it is
# what this check asserts on.
set -u
TMP="$1"
name="$2"
pass() { echo "PASS  $name ($1)"; }
fail() { echo "FAIL  $name ($1)"; }

HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
driver="$HERE/../../build/exec/idris2-rc2"
work="$TMP/${name}_inc"
rm -rf "$work" && mkdir -p "$work/Test198InlineCallArity"
cp "$HERE"/Hidden.idr "$HERE"/Provider.idr "$HERE"/Tiny.idr "$work/Test198InlineCallArity/"
cp "$HERE"/tiny.ipkg "$work/"
(cd "$work" && "$driver" --cg rc2 --inc rc2 --directive dumprcexpr --build tiny.ipkg > inc.log 2>&1)
dump="$(find "$work/build" -name Tiny.rcexpr 2>/dev/null | head -1)"
if [ -z "$dump" ]; then
    fail "the incremental build produced no Tiny.rcexpr dump, see $work/inc.log"
elif grep -Eq 'call [^ ]*:local \[[^]]*\]' "$dump"; then
    pass "the short named call survives the inliner with its single actual"
else
    fail "the inliner spliced the short call: no preserved 'call ...:local [v1]' in $dump"
fi