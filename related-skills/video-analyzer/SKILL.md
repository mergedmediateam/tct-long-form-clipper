---
name: video-analyzer
description: Transcribe and analyze videos as if watching them — combines visual frames, audio transcription, and structural analysis to produce a complete creative and strategic breakdown.
---

# Video Analyzer

Analyze videos as if watching them in real time — combining transcript, visual frames, and audio/music to produce a full creative breakdown. Used for reference analysis, viral deconstruction, and content strategy.

---

## Input Modes

Accept any combination of the following:

### Mode A — Transcript only
User pastes raw transcript or auto-generated captions.
→ Analyze copy, rhythm, structure, emotional arc, hook quality.

### Mode B — Screenshots / Frames
User provides images (key moments, screenshots, frame captures).
→ Analyze visual language, lighting, composition, color grade, text overlay, motion cues.

### Mode C — Transcript + Frames (Full Mode)
Both provided together.
→ Reconstruct the video experience: sync visuals to copy, analyze pacing, identify where emotional peaks land relative to what is said or shown.

### Mode D — URL (YouTube / public video)
User provides a link.
→ Instructions: ask user to paste the auto-generated transcript (YouTube → ... → Show transcript) and/or key screenshots. Then proceed in Mode A, B, or C.

---

## Analysis Output Structure

### 1. VIDEO SNAPSHOT
```
Title / Creator:
Platform:
Duration:
Format: [Vertical 9:16 / Horizontal 16:9 / Square]
Type: [Ad / Organic / Documentary / Tutorial / Cinematic]
```

### 2. TRANSCRIPT BREAKDOWN
If transcript provided:
- Full cleaned transcript with timestamps if available
- Identify: hook line / key lines / CTA / closing line
- Mark emotional weight of each line (neutral / tension / release / call)

```
[00:00] "Opening line" — [HOOK / emotional weight]
[00:04] "..." — [BUILD]
...
```

### 3. VISUAL BREAKDOWN
If frames provided — analyze each image:
```
FRAME [timestamp or order]
  Scene: [what is shown]
  Composition: [framing, subject position]
  Lighting: [type, direction, mood]
  Color: [palette, grade, contrast]
  Text overlay: [yes/no — content and placement]
  Motion cue: [static / implied / blur / slow-mo]
  Emotional read: [one word]
```

### 4. SYNC ANALYSIS (Full Mode only)
Map transcript beats to visual moments:
```
[00:00–00:03] VO: "..." | VISUAL: [description] → EFFECT: [why this combo works]
[00:03–00:07] VO: "..." | VISUAL: [description] → EFFECT: [...]
```

### 5. AUDIO & MUSIC
- Music genre and tempo
- Function: background / emotional driver / rhythm anchor / contrast
- Key moment where music and visuals align (hit point)
- SFX present? Yes/No — describe role

### 6. STRUCTURAL ANALYSIS
```
Hook:        [0:00–0:03] — mechanism used
Build:       [0:03–X]    — how tension is created
Payoff:      [X–Y]       — emotional or conceptual release
Exit/CTA:    [Y–end]     — how it closes
```

### 7. WHAT TO STEAL
Concrete, actionable list for creator's own content:
- Hook mechanic
- Copy pattern
- Visual technique
- Music strategy
- Structural beat
- Anything that created the strongest emotional response

Filter everything through: **dark / cinematic / minimalist** aesthetic. Flag if an element conflicts with this brand.

### 8. ONE-LINE VERDICT
Why this video works in a single sentence. The insight that matters most.

---

## How to Get a YouTube Transcript

Tell the user:
> Go to the video on YouTube → click `...` (more options) → `Show transcript` → copy all text and paste it here.

Or if yt-dlp is available on their system:
```bash
yt-dlp --write-auto-sub --skip-download --sub-format vtt -o transcript "VIDEO_URL"
```

---

## Tone

Be direct and analytical. No filler. Every observation must connect to something actionable. The goal is always: **what can the creator steal and use tomorrow**.
