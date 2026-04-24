# Seedance 2.0 — Prompt Engineering

ByteDance Seedance 2.0. Released Feb 8 2026. The current flagship for native 2K cinematic AI video with multi-shot coherence and multimodal fusion.

---

## Specs (April 2026)

- **Resolution:** native 1080p / 2K. 4K via upscale.
- **Duration:** 4–15s per clip. Multi-shot within one prompt via cuts.
- **Multimodal input:** up to **9 reference images + 3 video clips + 3 audio clips + text** in one pass. No other top-tier model accepts this much.
- **Audio:** native synced SFX, music, and phoneme-level lip-sync in 8+ languages. Put dialogue in quotes.
- **Aspect ratios:** 16:9, 9:16, 1:1.
- **Cost:** cheapest per-second in the top tier ($0.02–0.15/s by provider).
- **Tier variants:** Seedance 2.0 Fast (cheap, 1K), Seedance 1.5 Pro (legacy), Seedance 2.0 (default flagship).

---

## Prompt formula

```
Subject + Action + Scene + Camera movement + Lighting/Style
```

- **Minimum viable:** Subject + Action.
- **Word-count sweet spot:** 40–120 words. Past ~150 the model drops clauses.
- **Multi-shot syntax:** use `[00:00–00:03]` / `[00:03–00:08]` timecode brackets OR `cut to:` / `lens switch` between beats.
- **Elite trick:** name the actual camera/stock (Sony Venice, ARRI Alexa 35, Sony A7S3, iPhone 15 Pro front camera, Kodak Vision3 500T) — Seedance learned those looks in training.

---

## Camera moves Seedance understands

tracking shot · dolly in/out · pan left/right · truck · crane · whip pan · handheld · orbit · push-in · rack focus · static lock-off · selfie handheld · parallax

---

## Prompt patterns

### UGC selfie-style
```
A selfie video of [descriptor], arm visible in frame holding phone,
natural indoor window light, slightly grainy iPhone look, micro handheld sway.
She speaks to camera: "[line]". Soft blink, small smile mid-sentence,
brief hesitation before last word. Realistic skin texture, no face warping.
Shot on iPhone 15 Pro front camera, vertical 9:16.
```
**Signals:** `selfie video of` · `arm visible` · `slightly grainy` · micro-imperfections (hesitation, breath, blink, laugh) · `iPhone front camera`.

### Cinematic product hero
```
[00:00-00:04] Extreme close-up of [product] on matte black surface,
single hard key light from camera left, deep shadow falloff, volumetric haze.
Slow dolly-in, anamorphic lens flare across logo. Shot on ARRI Alexa 35,
2.39:1, 24fps, minimalist aesthetic, cinematic dark mood.
```

### Talking-head unboxing
```
Medium shot, creator at desk, warm lamp + window fill, holds [product box]
at chest height. Peels seal, lifts lid, reveals product with genuine surprise.
Camera static on tripod, shallow depth of field. "[dialogue in quotes]".
Natural eye contact, occasional glance down at product.
```

### Image-to-video (from Nano Banana still)
Write as **motion-only**. The still already holds the "what" — only describe what moves.
```
Slow dolly-in on subject, she tilts head, exhales, micro smile, blinks once.
Ends in stillness. Vertical 9:16, 5 seconds.
```
Always include an **end-state** (`ends in stillness`) — prevents render hangs, gives a clean last frame for the cut.

---

## Failure modes → workarounds

| Failure | Fix |
|---|---|
| Extra / melted fingers | Keep hands in motion, not static close-up. Add: `five fingers on each hand, anatomically correct` |
| Identity drift across cuts | Lock a reference image + reuse the **exact** descriptor string every shot |
| Hand-to-face reshuffles frame | Avoid prompting hand-to-face actions |
| Quick yaw turns break ear/temple | Head turns <45°. Prompt `slow head turn` |
| Garbled text in shot | Generate text in Nano Banana, feed as image input |
| Repeat-pattern wardrobe pulls focus | Solid colors for hero shots |
| Flicker / warp | Add `consistent lighting, stable framing` |

---

## Negative prompting

Seedance does NOT have a true negative field on ByteDance ModelArk — **phrase negatives as positives**:

- `no deformed hands` → `anatomically correct hands with five fingers`
- `no blur` → `sharp focus, crisp detail`
- `no flicker` → `stable framing, consistent lighting`

On fal.ai / WaveSpeed there IS a `negative_prompt` param. Reusable strings:
```
deformed, extra fingers, watermark, subtitles, low quality, warped face, flicker, duplicated limbs, text artifacts
```

---

## Multimodal fusion — how to actually use 9 images

The real Seedance superpower. Structure for consistent-character UGC:

1. **Image 1–3:** actor headshots (Nano Banana generated or real photos)
2. **Image 4–5:** product shots (3/4 angle + pack-front)
3. **Image 6–7:** location reference (kitchen, bathroom, street)
4. **Image 8–9:** wardrobe reference / color board
5. **Text prompt:** describes the action + motion only

Seedance locks identity across the clip by cross-referencing all 9.

---

## Choosing Seedance vs Kling vs Veo 3 vs Sora 2

| Need | Pick |
|---|---|
| Multi-shot coherence in one prompt | **Seedance 2.0** |
| Multimodal fusion (9 images + audio) | **Seedance 2.0** |
| Cheapest per-second top-tier | **Seedance 2.0** |
| Hyper-real skin micro-detail | Veo 3 |
| Crowd scenes / complexity | Sora 2 |
| Fast motion / action | Kling 3.0 |
| Stylized / artistic motion | Kling 3.0 |

**Default for this pipeline: Seedance 2.0.** Only pick another if the specific strength matters.

---

## Drop-in template

```
SHOT [N] — [timecode] — Seedance 2.0
References: [actor.jpg, product.jpg, location.jpg]
Prompt:
[Subject descriptor — verbatim across all shots] in [scene], [camera move],
[action + dialogue in quotes if any], [lighting + palette],
shot on [camera/stock], [aspect ratio], ends in [end-state].
```
