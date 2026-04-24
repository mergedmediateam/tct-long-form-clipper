# Hyperframes — Burned Captions Spec

Hyperframes renders the word-by-word captions that get baked into the clip. This is NOT the IG post copy.

## Inputs

- Clip master: `[clip-slug].mp4` (9:16, 1080×1920)
- Verbatim transcript: `[clip-slug].srt` (from Whisper, word-level timestamps)

## Caption settings

| Setting | Value |
|---------|-------|
| Font | Inter Bold |
| Case | ALL CAPS |
| Fill | White `#FFFFFF` |
| Stroke | Black, 3px on 1080w canvas |
| Reveal | One word at a time, synced to speech |
| Position | 65–70% down the canvas (below horizontal center) |
| Alignment | Center |
| Max words on screen | 1 (strict word-by-word) |

## Wordmark (TCT)

| Setting | Value |
|---------|-------|
| Asset | TCT wordmark (white) |
| Position | Horizontally centered, 3–5% from top edge |
| Size | Medium — balanced with the subject |
| Opacity | 100% |

## Rules

- Captions are **verbatim**. If the speaker says "I'm," do not render "I am." If they mumble or repeat, keep it.
- Never place captions over the speaker's face.
- Never render a full sentence on screen at once. One word. Always.
- Do not add punctuation that isn't in the transcript. No trailing periods, no question marks added by Hyperframes auto-correct.
- Export at 1080×1920 H.264 MP4, bitrate 12–15 Mbps.

## Handoff

Final captioned + wordmark-branded mp4 → save to `[clip-slug]/Ready to go/[clip-slug]_captioned.mp4` only after the ambient step (4) is decided. Intermediate lives as `[clip-slug]_cap_v1.mp4` in the root of the clip folder.
