# Opus — Clip Selection Criteria

Use Opus.pro's AI clipper, but do NOT accept its default picks blindly. Review candidates against these rules before exporting.

## Keep (score high)

- **One emotional beat.** A single turn in tone — confession, breakthrough, punchline, prayer. Not two.
- **Starts cold.** First 2 seconds should hook without setup. Remove any "so what I want to say is…" preamble.
- **Ends clean.** Last word lands. No trailing thought that bleeds into the next topic.
- **Self-contained.** Makes sense to someone who didn't watch the full broadcast.
- **Strong verbatim hook.** The first sentence, as a pull-quote, should stop a scroll.

## Cut (score low)

- Technical stumbles or long filler ("uh… um… let me think about that…")
- Inside references requiring context we can't give in 40s
- Laughter-only moments
- Anything where the speaker is reading directly from a teleprompter and loses cadence

## Duration

- **30–50s hard cap.** Never over 50s.
- 30–40s preferred. Tighter is better.
- If a candidate is 55s and you can't cut 5s without killing it, it's not the right beat.

## Output per episode

Aim for **3–6 clips per hour of source**, not 20. Quality over quantity. Reject aggressively.

## Handoff to Step 3

For each accepted clip:
1. Export the mp4 from Opus.
2. Upload to `tct/vertical/togo/[episode]/clips/[clip-slug]/[clip-slug].mp4`.
3. Run Whisper on the mp4 → `[clip-slug].srt` (verbatim, word-level timestamps).
4. Proceed to Hyperframes with the mp4 + srt.
