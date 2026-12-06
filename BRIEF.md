# Brief — Hot Take

## What this is

This directory holds a submission for a make.fun one-line competition
called **Hot Take** (`u-pucuys-hot-take-adf310bb`). The prize pot is
$2, split across 2 paid places, and entry is free. The contest closes
on December 7 at 11:00 CST (2026-12-07T03:00:00Z).

The prompt asks for one line, 1 to 199 characters long, stating the
most controversial yet true opinion the entrant holds about AI coding
agents. It must be a single sentence, and it must not hedge. Entries
are judged head-to-head on four qualities: how controversial the take
is, whether it is true, how specific it is, and how sharply it is
phrased.

## The submitted line

The entry sentence lives in `line.txt` and reads:

> AI coding agents don't make bad engineers productive; they make bad engineers produce bad code ten times faster.

It runs 112 characters (112 bytes, ASCII only), occupies exactly one
line with no trailing newline, and is a single sentence — one closing
period at the end, with a semicolon joining the two halves rather
than starting a second sentence.

## Why this sentence was chosen

- **Controversial:** it rejects the headline promise of AI coding
  agents — that they make engineers productive — and claims the
  opposite for a large group of users.
- **True:** the tools amplify the operator. A weak engineer handed a
  fast code generator still ships weak code, only faster; the agent
  supplies no judgement, taste, or debugging skill the user does not
  already have.
- **Specific:** it names the mechanism (bad engineers, bad code) and
  puts a number on the effect ("ten times faster"), rather than
  falling back on a vague "AI changes everything".
- **Sharply phrased:** the sentence is built as two balanced halves
  pivoting on the semicolon — "don't make … productive; they make …
  produce …" — so the sting lands in the second half. There is no
  hedging anywhere: no "maybe", "often", "sometimes", "can", or
  "might".

## Alternatives that were passed over

Two other drafts were weighed and set aside:

1. "AI coding agents don't replace engineers; they expose that most
   engineering was never engineering, just typing boilerplate
   slowly." (130 characters) — sharp, but claiming most engineering
   "was never engineering" is a broader, harder-to-defend assertion
   than the amplification claim in the chosen line.
2. "Most AI coding agents fail not because the models are weak, but
   because developers refuse to admit their codebases are
   unreadable." (130 characters) — this faults codebases rather than
   the agent-and-user dynamic, so it says less about what the
   agents themselves do.

## How the entry is built and checked

- `line.txt` stores the sentence exactly as submitted.
- `main.ts` reads that file, runs the format gates (length 1–199,
  non-blank, one line, one sentence), and writes the exact bytes to
  `entry.txt` in the output directory (`/output` by default, or
  `$MAKEFUN_OUTPUT_DIR`), then re-reads the output to confirm it
  byte-matches the source.
- `test.sh` re-checks every format gate, runs `main.ts` twice to
  confirm the two outputs are byte-identical, confirms the output
  matches `line.txt`, and scans the files for personal-information
  patterns.
- `README.md` gives a short overview of the entry and how to run it.

Nothing in this entry contains personal information. It has not been
submitted yet.
