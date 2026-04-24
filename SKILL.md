---
name: tct-long-form-clipper
description: Use when converting a long-form TCT video (sermon, broadcast, interview, 30–90 min) into publish-ready short-form 9:16 Instagram clips. Orchestrates the 7-step TCT Clipper pipeline — ingest, clip (Opus + Whisper), burned captions (Hyperframes), optional ambient audio (Envato/Artlist), thumbnails (Higgsfield Nano Banana 2), AI-generated IG post description, and Notion review. Invoke whenever the user provides a long video, drops one into the TCT Drive, or asks to "clip," "make shorts from," "generate reels from," or "run the TCT clipper on" a long-form video.
---

# TCT Long-Form Clipper

Canonical 7-step pipeline that turns one long TCT video into multiple publish-ready 9:16 Instagram clips. Each clip ships with word-by-word burned captions, optional ambient bed, on-brand thumbnail, and AI-written Instagram post description — all reviewed inside Notion before publish.

**Read `SETUP.md` once per install. Read this file every time the skill runs.**

---

## Terminology — DO NOT mix

| Term | Meaning | Rendered by |
|------|---------|-------------|
| **Captions** | Word-by-word text burned ON the video | Hyperframes (Step 3) |
| **IG Description** | The Instagram post copy under the video | AI text generation (Step 6) |

Never call the IG Description "captions." The two steps are distinct tools with distinct outputs.

---

## The 7 Steps

### Step 1 — Ingest
- User drops `long.mp4` (or equivalent) into `tct/vertical/togo/[episode-slug]/` on Drive.
- Skill creates a **Source Video** row in Notion (see `references.md` for DB ID).
- The Source Video row is dual-linked to the Clips DB.
- If the user provides the video locally instead, upload it to the episode folder first via `rclone` (see `SETUP.md`).

### Step 2 — Clip (Opus + Whisper)
- **Opus.pro** — scan the long video, extract clip candidates. Selection criteria in `prompts/opus-clip-selection.md`.
- Target clip duration: **30–50s** (never over 50s).
- **Whisper** — re-transcribe each clip's audio with word-level timestamps. Never trust Opus's SRT — it paraphrases.
- Output: per-clip mp4 + verbatim SRT stored in `tct/vertical/togo/[episode]/clips/[clip-slug]/`.

### Step 3 — Captions (Hyperframes)
- Import clip + verbatim transcript into Hyperframes.
- Apply TCT caption style (see `brand.md`): Inter Bold, all-caps, white fill, 3px black stroke, **word-by-word reveal**, positioned 65–70% down the 9:16 canvas.
- Apply TCT wordmark: white, top-center, 3–5% from top.
- Full spec: `prompts/hyperframes-captions.md`.

### Step 4 — Ambient Audio (OPTIONAL)
- Skip when the clip is already audio-rich (music playing, crowd, strong ambience).
- Otherwise, inside Hyperframes, add one ambient bed from **Envato Elements** or **Artlist**.
- Mix quiet — **felt, not heard**. If it competes with the voice, drop gain or drop the track.
- Selection guidance: `prompts/ambient-audio.md`.

### Step 5 — Thumbnails (Higgsfield Nano Banana 2)
- No API — driven via the Chrome MCP in the user's browser session.
- Generate **4 thumbnail variants** per clip. Model: Nano Banana 2. Format: 9:16 @ 2K.
- Saved to `[clip-slug]/Mira draft/` on Drive.
- Prompt template: `prompts/higgsfield-thumbnail.md`.

### Step 6 — IG Description (AI-generated)
- Write the Instagram post copy for each clip. Not burned captions — the post body.
- Rules: hook ≤125 chars on line 1 (before IG's "more" cutoff), body 150–300 chars total, IG hard limit 2,200, question or CTA to drive comments, TCT voice (faith / persecution / hope — no clickbait), 3–5 niche hashtags at the end.
- Template: `prompts/ig-description.md`.

### Step 7 — Review in Notion
- Create a Clip page under the Clips DB linked to the Source Video (see `templates/notion-clip-page.md` for structure).
- Page sections: `🎬 Video`, `🖼️ Portadas — Mira draft` (☐/☑ table), `Production notes`, `Verbatim caption text`, `IG Description` (editable), `Review checklist`.
- When the user ticks ☑ on one thumbnail row, move that file on Drive from `Mira draft/` → `Ready to go/`.
- Once ☑ is locked, the post is ready to publish manually on Instagram.

---

## Execution notes

- Follow the steps **in order**. Do not collapse Clip + Captions into one step.
- Step 4 is the only optional step. Every other step is required.
- If any external tool is unavailable (Hyperframes, Higgsfield), pause and ask the user — do not silently substitute.
- Verbatim is non-negotiable. If the Whisper transcript and the Opus SRT disagree, trust Whisper.
- Duration cap at 50s is strict. Shorter (30–40s) is preferred when content allows.

## Files in this skill

| File | What it's for |
|------|---------------|
| `SETUP.md` | One-time install on a new laptop |
| `brand.md` | TCT colors, fonts, wordmark placement, caption style |
| `references.md` | Notion DB IDs, Drive folder IDs, rclone remote name |
| `prompts/opus-clip-selection.md` | Clip candidate selection rules |
| `prompts/hyperframes-captions.md` | Full caption render spec |
| `prompts/ambient-audio.md` | When and how to add ambient |
| `prompts/higgsfield-thumbnail.md` | Thumbnail prompt template |
| `prompts/ig-description.md` | IG post copy template |
| `templates/notion-clip-page.md` | Notion clip page structure |
| `related-skills/` | Complementary skills (viral-reel-pipeline, video-analyzer, script, publish) |
| `overview.pdf` | The 11-slide TCT Clipper deck |

## When to ask the user vs. proceed

**Proceed automatically** for: ingest, Opus clip extraction, Whisper transcription, Notion row creation, IG Description generation.

**Ask first** for: which clips from the Opus candidate list to finalize, whether to add ambient audio on a given clip, thumbnail prompt variations, final Notion publish-lock.

Never auto-post to Instagram. The pipeline stops at "ready to publish."
