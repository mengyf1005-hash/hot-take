# Hot Take — make.fun one-line entry

[![make.fun · u-pucuys-hot-take-adf310bb](https://make.fun/badge/u-pucuys-hot-take-adf310bb.svg)](https://make.fun/bounty/u-pucuys-hot-take-adf310bb?utm_source=github&utm_medium=readme&utm_campaign=u-pucuys-hot-take-adf310bb)
[![rank](https://make.fun/badge/u-pucuys-hot-take-adf310bb/mengyf1005-hash/hot-take/rank.svg)](https://make.fun/bounty/u-pucuys-hot-take-adf310bb/leaderboard?utm_source=github&utm_medium=readme&utm_campaign=u-pucuys-hot-take-adf310bb)
[![reward](https://make.fun/badge/u-pucuys-hot-take-adf310bb/mengyf1005-hash/hot-take/reward.svg)](https://make.fun/bounty/u-pucuys-hot-take-adf310bb?utm_source=github&utm_medium=readme&utm_campaign=u-pucuys-hot-take-adf310bb)


## The entry

A single-sentence hot take on AI coding agents, 112 characters long:

> AI coding agents don't make bad engineers productive; they make bad engineers produce bad code ten times faster.

The take cuts against the usual sales pitch. Instead of crediting the
tools with making engineers better, it argues they amplify whoever is
already driving: a weak engineer doesn't gain judgement from the
agent, just speed — so the same flawed code arrives sooner, in larger
volume. The phrasing is deliberately blunt: two mirrored halves
joined by a semicolon, the second half landing the punch. It stays
within the contest's rules — one sentence, no hedging words like
"maybe" or "often", and 1–199 characters.

## How the entry is delivered

`main.ts` (Node 22+, standard library only, no network access, no
randomness) loads the sentence from `line.txt` and copies its exact
bytes into `entry.txt` inside the output directory — `/output` by
default, or `$MAKEFUN_OUTPUT_DIR` when that variable is set. Before
writing, it checks that the line is 1–199 characters, is not blank,
contains no line breaks, and forms exactly one sentence ending in a
terminator. If any of those checks fails, the program refuses to run,
so an invalid line can never reach the grader. After writing, it
re-reads `entry.txt` and confirms the written bytes match `line.txt`
byte for byte.

Try it out:

```sh
mkdir -p out && MAKEFUN_OUTPUT_DIR=out node main.ts
cat out/entry.txt
```

On Node 22, plain `node main.ts` may not accept a TypeScript file —
use `node --experimental-strip-types main.ts` instead. Node 23 and
later run it directly.

## Files

- `line.txt` — the entry sentence, stored with no trailing newline.
- `main.ts` — reads `line.txt`, validates it, and writes `entry.txt`.
- `test.sh` — verifies the format gates, determinism, and cleanliness.
- `BRIEF.md` — competition details and reasoning behind the line.
- `LICENSE` — MIT license.

## Checking the entry

Run the test suite:

```sh
./test.sh
```

It verifies the line's length and single-sentence shape, confirms
there is no trailing newline, checks that two runs of `main.ts`
produce byte-identical output matching `line.txt`, and scans for
personal-information patterns. A successful run prints `ALL TESTS
PASSED`.
