# Nano Banana — Prompt Engineering (Gemini Image)

Google's image model line. Unmatched at **text rendering, multi-image composition, and character consistency**. Default for stills that will be animated by Seedance / Kling / Pika.

---

## Version ladder (April 2026)

| Name | Real ID | Use for |
|---|---|---|
| **Nano Banana** (original) | Gemini 2.5 Flash Image | Free tier, fast drafts, 1K |
| **Nano Banana Pro** | Gemini 3 Pro Image (Nov 2025) | **Hero shots.** 2K/4K, "thinking" process, 14-image composition, perfect text |
| **Nano Banana 2** | Gemini 3.1 Flash Image (Mar 2026) | Batch/iteration. Pro quality at Flash speed. 5-character + 14-object consistency |

**Default picks:**
- Hero / final frame → **Nano Banana Pro**
- Storyboard / batch → **Nano Banana 2**
- Quick drafts → **Nano Banana** (free)

---

## Prompt formula

```
Subject + Action + Composition + Style + Lighting + Camera
```

**Rules from Google's own docs:**
- Write in natural-language sentences, NOT tag soup. Drop "4K, masterpiece, trending on artstation" — hurts output.
- For text in images: **converse first, generate second.** Ask Gemini to draft the copy, then request the image with that copy locked in.
- Reuse the **exact same short descriptor string** across a storyboard to hold character.

---

## Aspect ratio / resolution controls (2026)

- Specify in the prompt: `9:16 vertical`, `16:9`, `1:1 square`, `2.39:1 anamorphic`, `3:4`, `4:3`, `2:3`, `3:2`.
- API exposes resolution flag: **1K / 2K / 4K** (Pro only).

---

## Prompt patterns

### Product photography (e-commerce hero)
```
Studio product photograph of [product], centered, filling 85% of frame,
pure white seamless background (RGB 255,255,255), three-point softbox lighting,
shot on Hasselblad H6D 100mm macro, f/11, sharp across surface,
subtle contact shadow, e-commerce ready, 2K.
```

### UGC reference fusion (consistent actor)

**Pass 1 — build the actor once:**
```
Portrait of [28yo woman, olive skin, shoulder-length brown hair, small nose stud],
neutral expression, soft window light, cream background, headshot,
shot on 85mm, shallow DOF, photoreal.
```
Save as `actor.jpg`. Lock the descriptor string — reuse VERBATIM.

**Pass 2 — reuse as reference in every new shot:**
```
[Reference: actor.jpg] Same woman, now holding [product.jpg] at eye level
in a bright minimalist kitchen, morning window light from left, slight smile,
lifestyle photography, 9:16 vertical, shot on Sony A7 IV 35mm.
```
Load both reference images. Descriptor string identical.

### Cinematic still (feeds Seedance/Kling)
```
Low-angle medium shot of [subject] in rain-slick Tokyo alley at night,
neon kanji signage reflections on wet asphalt, single practical red light,
volumetric haze, anamorphic framing 2.39:1, ARRI Alexa look,
Deakins-inspired lighting, moody minimalist.
```

### Ad creative with text overlay
```
Magazine-style poster, [product] hero composition on deep charcoal gradient,
bold white serif headline top-left reading exactly: "QUIET LUXURY",
small sans subtext below: "Launching Spring 2026",
minimalist editorial layout, 9:16, 4K.
```
Text goes in **quotes with "reading exactly:"** — single biggest Nano Banana unlock.

---

## Character consistency — the real workflow

1. Generate 1–3 clean, well-lit headshots of the actor (Pass 1 prompt above).
2. Upload those as references in **every** subsequent prompt.
3. Use the **same descriptor phrase word-for-word** in every prompt.
4. Nano Banana 2 holds 5 characters + 14 objects stable across a storyboard in one workflow.
5. Hand off the resulting stills to Seedance 2.0 (also pass the actor reference — Seedance accepts 9 images).

---

## What Nano Banana does *better* than everyone

| Strength | vs MJ / Flux / Imagen |
|---|---|
| **Perfect text rendering** (packaging, logos, long sentences, non-Latin) | Nobody is close |
| **14-image composition** in one frame | MJ maxes at ~5 with cref/sref |
| **Search Grounding** (real brand logos / landmarks via Google) | Unique to Gemini |
| **Thinking process** (reasons before drawing, fixes hand counts + object logic) | Unique |
| **Native 2K/4K** | Imagen 4 also, but without thinking |

**Weakness:** less painterly / stylized than Midjourney v7. For raw aesthetic "taste" on non-product shots, Midjourney can still edge it.

---

## Failure modes → workarounds

| Failure | Fix |
|---|---|
| Product label wrong | Quote exact copy: `reading exactly: "LUMEN GLOW"` |
| Face drifts across stills | Same reference image + identical descriptor phrase |
| Over-stylized / cartoony | Drop "style" tags, write plainly, add `photoreal, natural skin texture` |
| Background too busy | Specify background explicitly: `cream textured background, soft gradient` |
| Low-quality "AI look" | Add camera + lens: `shot on Sony A7 IV, 35mm, shallow DOF` |

---

## Handoff to Seedance 2.0

1. Generate still at target aspect ratio (9:16 for reels).
2. Feed still as `image input` to Seedance.
3. Seedance prompt = **motion-only description.** Do NOT re-describe what's already in the image.
4. Pass the actor reference image to Seedance multimodal too (locks identity across shots).

---

## Drop-in template

```
STILL [N] — Nano Banana Pro
References: [actor.jpg, product.jpg, location.jpg]  ← as applicable
Prompt:
[Subject descriptor — verbatim] [in scene], [composition],
[lighting], [camera/lens], [aspect ratio + resolution].
Text on image (if any): reading exactly: "[EXACT COPY]"
```
