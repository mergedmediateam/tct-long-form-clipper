# Higgsfield — Thumbnail Prompt Template

Higgsfield has no API. Drive it through the browser via Chrome MCP while logged into `higgsfield.ai`.

## Model + format

- Model: **Nano Banana 2**
- Aspect: **9:16 vertical**
- Resolution: **2K**
- Variants: **4 per clip**

## Prompt structure

```
A cinematic 9:16 portrait still from a faith broadcast. [SUBJECT DESCRIPTION FROM THE CLIP].
Dark moody lighting, dramatic shadow, shallow depth of field, film grain.
Mood: [MOOD — grief / hope / conviction / revelation].
Color palette: deep navy, warm amber key light, soft white fill.
Framing: medium close-up, eye-level, centered subject with negative space above for title.
No text overlays, no logos, no graphic elements — clean photographic still.
```

Replace `[SUBJECT DESCRIPTION]` with a one-line description pulled from the clip's opening line or core beat. Replace `[MOOD]` with the single dominant emotion of the clip.

## Variation strategy

Run 4 prompts with different `[MOOD]` + lighting variations:
1. Grief / low-key blue lighting
2. Hope / warm golden-hour key
3. Conviction / high-contrast chiaroscuro
4. Revelation / soft diffused window light

Each variant should feel distinct enough that the operator has a real choice — not 4 near-duplicates.

## Saving

Download all 4 variants. Upload to Drive:
```
tct/vertical/togo/[episode]/clips/[clip-slug]/Mira draft/
  thumb_01.jpg
  thumb_02.jpg
  thumb_03.jpg
  thumb_04.jpg
```

## Notion hand-off

Add all 4 to the `🖼️ Portadas — Mira draft` table on the Clip page with ☐ checkboxes.
When the user marks ☑ on one row, move that file from `Mira draft/` → `Ready to go/`.

## Important

Never overlay the TCT wordmark in Higgsfield — the wordmark goes on the VIDEO in Hyperframes (Step 3), not on the thumbnail. Thumbnails stay clean.
