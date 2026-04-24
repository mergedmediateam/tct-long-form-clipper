---
name: viral-reel-pipeline
description: End-to-end viral Reel pipeline for dark-cinematic AI brand films AND UGC product promos. TRIGGER when the user arrives with a video idea, spec ad concept, product/song/image spark, UGC brief, or says "I have a video idea / I want to make a video / help me turn this into a reel / spec ad for X / UGC for product Y". Produces: sharpened concept, 5 hook options, full script with retention beats, shot-by-shot prompts tuned to the right model (Seedance 2.0, Nano Banana Pro/2, Higgsfield, Free Pika, Midjourney), caption + CTA keyword + DM flow, and a lead-magnet pick. Auto-picks CINEMATIC vs UGC mode from the brief. Do NOT use for: editing existing scripts (use script-writer), analyzing other creators' videos (use viral-content-analyzer), or standalone brainstorming (use brainstorming).
---

# Viral Reel Pipeline

One-shot workflow: idea in → publish-ready package out. Built for @santi.alvaa's dark-cinematic AI reels modeled after @timkoda_.

**Non-negotiables (from CLAUDE.md):** all outputs in English. Dark / cinematic / minimalist. Goosebumps bar. No filler, no explanation, no caveats in final output.

---

## When this fires

- "I have a video idea about X"
- "I want to make a reel about X"
- "Spec ad for [brand/product]"
- User drops a song / image / product as a spark
- "Turn this into a viral video"
- Any variation where the user arrives with a creative seed and wants the full package

If the user is blank (no idea at all), run the `brainstorming` skill first, pick one concept, then enter this pipeline.

---

## Mode selection (do this first, silently)

Pick ONE mode based on the brief:

- **CINEMATIC mode** — brand films, mood pieces, spec ads with big-idea voiceover, no specific product CTA. Uses `hooks.md` manifesto/negation/philosophical hooks. Higgsfield / Kling / Midjourney as primary tools.
- **UGC mode** — specific product to sell, needs to feel authentic, "real user" vibe. Uses `ugc-mode.md` hooks (pain / question / transformation). Nano Banana Pro + Seedance 2.0 selfie as primary tools.

**Signals that force UGC mode:** user mentions a specific product/brand to promote · mentions "UGC" · mentions a specific actor or "real person" · mentions conversion / sales / link in bio / discount code.

**Signals that force CINEMATIC mode:** user references Casio Time / Tim Koda / brand film / mood / "goosebumps" / song-driven / no product mentioned.

When ambiguous → default CINEMATIC.

---

## The Pipeline — 7 beats, one output

Execute all 7 in order. Do NOT ask the user questions unless the idea is genuinely ambiguous (missing product/brand for a spec ad). Default to taste — pick and proceed.

### 1. Sharpen the Concept (silent step — do not output)

Extract:
- **Core emotion** (1 word: dread, awe, longing, defiance, reverence)
- **Central image** (the one frame that carries the idea)
- **Claim** (what the video is secretly arguing)
- **Audience read** ("brands who X" or "creators who Y")

If the idea is a product, ask internally: *what is the mythic version of this?* A watch becomes time itself. A chair becomes stillness. A SaaS becomes silence at 3am.

### 2. Generate 5 Hooks

Use 5 different frameworks from the relevant file for the active mode:
- **CINEMATIC mode** → `references/hooks.md` (manifesto, negation, I-built, philosophical…)
- **UGC mode** → `references/ugc-mode.md` (pain, question, transformation, confession…)

Each hook = one visual + one line, under 7 words. Star (⭐) the strongest. Do not explain the picks.

### 3. Write the Script

- **CINEMATIC mode** → HTRMC structure from `references/script-structure.md` (Hook → Tension → Reveal → Montage → Close).
- **UGC mode** → structure from `references/ugc-mode.md` (Hook → Context → Product intro → Proof → Casual CTA).

Target 25–30s unless the user said otherwise. Output format:

```
TITLE: [working title]
DURATION: [Xs]
TONE: [1–3 words]
CORE EMOTION: [1 word]

[0–3s] HOOK
VISUAL: …
VO: "…"
SFX: …

[3–8s] TENSION
…

[8–18s] REVEAL
…

[18–26s] MONTAGE
…

[26–30s] CLOSE
VISUAL: …
VO / TEXT: "…"
CTA: "Comment [KEYWORD] for [deliverable]"
```

Plant a retention beat at 3s, 7s, 15s (see `references/script-structure.md`).

### 4. Shot List + Prompts (model-specific)

Pick the model per shot based on what it does best. Do NOT default blindly — match the tool to the shot.

**Model selection rules:**

| Shot type | Still model | Motion model |
|---|---|---|
| UGC selfie / talking-head / consistent-actor | **Nano Banana Pro** (first pass) + **Nano Banana 2** (batch stills) | **Seedance 2.0** (accepts 9 refs, native lip-sync) |
| UGC product hero / pack shot | **Nano Banana Pro** (perfect text on labels) | **Seedance 2.0** |
| Cinematic brand film / mood piece | **Midjourney** (`--style raw --ar 9:16`) | **Higgsfield** or **Kling 3.0** via Free Pika |
| Product with exact label / ad poster with text | **Nano Banana Pro** (nobody renders text better) | **Seedance 2.0** |
| Stylized / painterly / surreal | **Midjourney v7** | **Kling 3.0** |
| Multi-shot in one generation | Skip stills | **Seedance 2.0** (multi-shot syntax) |

**Prompt references:**
- `references/prompt-engineering.md` — general dark-cinematic phrase banks, DP/film refs
- `references/models-seedance.md` — Seedance 2.0 formula, multimodal fusion, failure-mode fixes
- `references/models-nano-banana.md` — Nano Banana Pro/2 formula, text rendering, character consistency

**Format per shot:**

```
SHOT [N] — [timecode] — [Still: MODEL] → [Motion: MODEL]
Still prompt:
"…"
Motion prompt:
"…"
References: [actor.jpg, product.jpg, location.jpg] (when used)
```

**Rules:**
- One DP/director reference max per prompt (stacking cancels).
- Seedance motion prompts describe **motion only** when fed a still — do not re-describe what's in the image.
- Nano Banana text goes in quotes with `reading exactly: "…"`.
- Always include camera/lens/lighting/palette/end-state for motion.
- Negative prompts only when a specific artifact is failing.
- In UGC mode, build an **actor reference** once (Pass 1 in `models-nano-banana.md`), then reuse the reference image + identical descriptor string across every shot.

### 5. Caption + Keyword + DM Flow

Use `references/engagement-loop.md`. Output:

```
CAPTION:
[mirror-line of the hook, <125 chars]
[1-line payoff / proof]
Comment [KEYWORD] for [deliverable]

#tag1 #tag2 #tag3 #tag4 #tag5   ← max 5

KEYWORD: [1 word, 6–9 letters, UPPERCASE]
VARIANTS (for ManyChat "contains"): [misspellings]

DM FLOW (3 messages):
1. Warm: "…"
2. Asset: [link / PDF / Notion]
3. Soft ask: "Reply [X] if you want the full breakdown"
```

### 6. Lead Magnet Pick

From `references/lead-magnets.md`, pick the one that matches this video's theme. Give it a 1-line pitch and a build-time estimate. If no stocked magnet fits, propose a new one Alvar can build in <1 day.

### 7. Production Note (one line)

End with a single Tim-Koda-grade note: what will make or break this video. Example: *"The hold at 15s is the whole film — do not cut early."*

---

## Output rules

- **No preamble, no summary, no "here's your package."** Go straight to output.
- **All English.** Even if the user wrote the prompt in Spanish.
- **No emojis unless the user asked.**
- **No questions back to the user** unless the brief has an irresolvable gap.
- **Taste over frameworks** — if a hook feels generic but passes the formula, kill it and write another.
- **Don't explain your choices.** The output is the explanation.

---

## Reference files

Claude: load these when executing the pipeline.

- `references/hooks.md` — 10 cinematic hook formulas (manifesto, negation, I-built, philosophical…)
- `references/ugc-mode.md` — UGC hooks, 6 formats, real-user lighting tropes, full 30s skincare reference build
- `references/script-structure.md` — HTRMC beats, retention timing, cadence rules
- `references/prompt-engineering.md` — Higgsfield MCSLA, Free Pika, Midjourney, Sora/Veo phrase banks + DP/film references
- `references/models-seedance.md` — Seedance 2.0 formula, multimodal fusion (9 refs), failure-mode fixes
- `references/models-nano-banana.md` — Nano Banana Pro/2 formula, text rendering, character consistency workflow
- `references/engagement-loop.md` — caption template, keyword rules, DM flow, IG 2026 ranking signals
- `references/lead-magnets.md` — 10 rotating deliverables with build time

---

## Anti-patterns (kill on sight)

- Generic talking-head hooks ("3 tips for…") — breaks the aesthetic contract
- Over-described prompts stacking 3+ DP names — model cancels it into soup
- Hashtag stuffing (>5 tags in 2026 actively hurts reach)
- Giveaway language ("free, winner, chance") — triggers Meta promo classifiers
- Lifted shadows in cinematic shots — amateur tell
- Caption CTAs that aren't the exact ManyChat keyword
