#!/bin/sh
# Hot Take entry — validation suite.
#
# What gets checked:
#   * line.txt is one line, with no trailing newline, 1-199 chars,
#     a single sentence ending in a terminator, and no hedging words
#   * line.txt carries no personal-information patterns
#   * main.ts produces output matching line.txt, and two runs agree
#     byte for byte
# Exits 0 when every check passes, non-zero otherwise.
set -eu
cd "$(dirname "$0")"

ok() { printf 'ok - %s\n' "$1"; }
bad() { printf 'FAIL - %s\n' "$1" >&2; exit 1; }

ENTRY=line.txt

# ---- the stored line exists ----
test -f "$ENTRY" || bad "$ENTRY is missing"

# ---- no trailing newline: the final byte must not be 0a ----
final_hex=$(tail -c 1 "$ENTRY" | od -An -tx1 | tr -d ' \n')
if [ "$final_hex" = "0a" ]; then
  bad "$ENTRY ends with a newline"
fi
ok "ends without a trailing newline (final byte: $final_hex)"

# ---- exactly one line: zero newline characters, no carriage returns ----
nl_count=$(wc -l < "$ENTRY")
if [ "$nl_count" -ne 0 ]; then
  bad "$ENTRY contains $nl_count newline(s)"
fi
if grep -q "$(printf '\r')" "$ENTRY"; then
  bad "$ENTRY contains a carriage return"
fi
ok "single line"

# ---- length within the 1-199 character gate, ASCII only ----
n_chars=$(wc -m < "$ENTRY")
n_bytes=$(wc -c < "$ENTRY")
if [ "$n_chars" -lt 1 ] || [ "$n_chars" -gt 199 ]; then
  bad "line is $n_chars characters, outside the 1-199 gate"
fi
if [ "$n_chars" -ne "$n_bytes" ]; then
  bad "line is not ASCII-only ($n_chars chars but $n_bytes bytes)"
fi
ok "length is $n_chars characters / $n_bytes bytes, inside 1-199"

# ---- one sentence: exactly one terminator, sitting at the end ----
n_terms=$(tr -cd '.!?' < "$ENTRY" | wc -c)
if [ "$n_terms" -ne 1 ]; then
  bad "found $n_terms sentence terminators, expected exactly 1"
fi
content=$(cat "$ENTRY")
case "$content" in
  *.) ok "single sentence, ends with a period" ;;
  *\!|*\?) ok "single sentence, ends with a terminator" ;;
  *) bad "line does not end in a sentence terminator" ;;
esac

# ---- no hedging words (whole-word, case-insensitive) ----
for hedged in maybe perhaps sometimes often usually might could possibly probably; do
  if grep -qiE "(^|[^a-z])${hedged}([^a-z]|$)" "$ENTRY"; then
    bad "hedging word present: $hedged"
  fi
done
ok "no hedging words found"

# ---- no personal-information patterns ----
if grep -qE '[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}' "$ENTRY"; then
  bad "email-like pattern in $ENTRY"
fi
if grep -qE 'https?://|www\.' "$ENTRY"; then
  bad "URL in $ENTRY"
fi
if grep -qE '[0-9]{7,}' "$ENTRY"; then
  bad "long digit run in $ENTRY"
fi
ok "no personal-information patterns (email / URL / long digit run)"

# ---- run main.ts twice; outputs must match each other and line.txt ----
invoke_main() {
  # Node 23+ executes .ts directly; Node 22 needs the strip-types flag.
  node main.ts >/dev/null 2>&1 || node --experimental-strip-types main.ts
}

rm -rf run_a run_b
mkdir -p run_a run_b
MAKEFUN_OUTPUT_DIR=run_a invoke_main
MAKEFUN_OUTPUT_DIR=run_b invoke_main

if ! cmp -s run_a/entry.txt run_b/entry.txt; then
  bad "two runs produced different output"
fi
ok "two runs byte-identical"

if ! cmp -s run_a/entry.txt "$ENTRY"; then
  bad "entry.txt does not match $ENTRY exactly"
fi
ok "entry.txt matches $ENTRY byte-for-byte"

out_size=$(wc -c < run_a/entry.txt)
if [ "$out_size" -ne "$n_bytes" ]; then
  bad "entry.txt is $out_size bytes, expected $n_bytes"
fi
ok "entry.txt is $n_bytes bytes"

rm -rf run_a run_b
echo "ALL TESTS PASSED"
