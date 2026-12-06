// Hot Take — make.fun one-line entry.
//
// What this program does: it loads the entry sentence from the
// line.txt file next to it and copies those bytes verbatim into
// entry.txt inside the output directory (defaults to /output,
// overridable with MAKEFUN_OUTPUT_DIR). It does not fetch, invent,
// or alter the sentence — sourcing it from the file keeps the
// delivered bytes and the stored line in lockstep.
//
// Requirements: Node 22 or newer, standard library only. No
// network access, no random values, no timestamps — every run
// produces the same output for the same line.txt.
//
// Usage outside the grading container:
//   mkdir -p out && MAKEFUN_OUTPUT_DIR=out node main.ts
// Node 22 needs: node --experimental-strip-types main.ts
// (Node 23 and later run .ts files directly.)

import { mkdirSync, readFileSync, writeFileSync } from "node:fs";
import { dirname, join } from "node:path";
import { fileURLToPath } from "node:url";

function die(message: string): never {
  throw new Error(`hot-take entry rejected: ${message}`);
}

// Locate line.txt beside this script, wherever it is invoked from.
const here = dirname(fileURLToPath(import.meta.url));
const raw = readFileSync(join(here, "line.txt"));
const line = raw.toString("utf8");

// Gate 1 — length: the competition wants 1 to 199 characters.
if (line.length < 1 || line.length > 199) {
  die(`length is ${line.length} characters, must be 1-199`);
}

// Gate 2 — not blank.
if (line.trim() === "") {
  die("line is only whitespace");
}

// Gate 3 — exactly one line: no embedded line breaks of either kind.
if (line.includes("\n") || line.includes("\r")) {
  die("line contains a line break");
}

// Gate 4 — exactly one sentence: a single closing mark, at the end.
const closers = line.match(/[.!?]/g) ?? [];
if (closers.length !== 1 || !/[.!?]$/.test(line)) {
  die("line must be a single sentence ending in . ! or ?");
}

// Deliver the stored bytes untouched — no re-encoding, no newline.
const outDir = process.env.MAKEFUN_OUTPUT_DIR ?? "/output";
mkdirSync(outDir, { recursive: true });
const outPath = join(outDir, "entry.txt");
writeFileSync(outPath, raw);

// Determinism guard — verify what was written is exactly what was
// read: re-read entry.txt and fail if it does not byte-match line.txt.
// This catches a partial write, a disk error, or any accidental
// transformation between read and write.
const written = readFileSync(outPath);
if (!written.equals(raw)) {
  die(
    `entry.txt does not byte-match line.txt (${written.length} bytes written, ${raw.length} bytes expected)`
  );
}

console.log(`wrote entry.txt (${line.length} characters)`);
