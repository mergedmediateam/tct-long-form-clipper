# Prompt Engineering — Dark Cinematic AI Video

For Higgsfield, Free Pika (Kling), Midjourney, Sora 2, Veo 3.1. All tuned to the dark / cinematic / minimalist aesthetic.

**Hard rule: one DP or one film reference per prompt.** Stacking ("Deakins + Lubezki + Fincher") cancels into generic cinematic soup.

---

## Higgsfield — MCSLA formula

`Model · Camera · Subject · Look · Action`

**Skeleton:**
> "Shot on ARRI Alexa 35, 35mm anamorphic, slow dolly-in on [subject], low-key chiaroscuro lighting, deep blacks, film grain, inspired by Roger Deakins — [subject] turns slowly toward camera and settles."

Always include an **end-state** (*"…settles into stillness"*) — prevents render hangs and gives a clean last frame for the cut.

## Free Pika / Kling

- **Prompt length:** 40–60 words for Kling 2.5 Turbo, 60–100 for 2.6/3.0.
- **Image-to-video:** describe *motion only* (15–40 words). Never re-describe the still.
- **Trigger words to avoid** (aggressive filter): *shirtless, bare feet, embracing, blood, knife.*
- **Motion verbs that render cleanly:** dolly, push, orbit, crane, tilt, rack focus, parallax, drift, settle.

## Midjourney (stills to animate)

`--ar 9:16 --style raw --stylize 100`

Pair with:
> "35mm film still, anamorphic, low-key, Kodak Vision3 500T, deep blacks, muted palette, cinematic, hyper-detailed skin, subtle film grain."

Avoid `--stylize 1000` — kills realism. Avoid `--weird` for cinematic work.

## Sora 2 / Veo 3.1

Shot-language beats adjectives.
> "Slow push-in, 4 seconds, subject inhales, holds, looks up."

beats

> "Cinematic dramatic shot of someone looking up."

Always include duration + one emotional verb.

---

## Camera phrase bank (reusable)

**Moves:** slow dolly-in · orbital dolly · static lock-off · low-angle hero · push-through · handheld whisper · rack focus · parallax · crane down · tilt up · drift · settle

**Framing:** anamorphic close-up · 2.39:1 framing · shallow depth of field · tight 2-shot · wide architectural · over-shoulder

**Lenses:** 35mm anamorphic · 50mm · 85mm · wide 24mm · macro 100mm

**Cameras / stocks:** ARRI Alexa 35 · RED Komodo · Kodak Vision3 500T · 16mm documentary

---

## Lighting vocab (dark cinematic)

low-key lighting · chiaroscuro · single practical source · rim light · backlit silhouette · hard side light · motivated light · sodium vapor glow · moonlight through blinds · rainlight reflections · neon wash · tungsten practicals · negative fill · volumetric haze · deep shadow falloff

---

## Mood / atmosphere phrases

muted desaturated palette · teal-and-amber restraint · monochrome with one accent · moody · melancholic · foreboding · sacred stillness · liminal · architectural quiet · cinematic realism · film grain subtle · cold blue shadows · warm tungsten window · fog on window · rain on pavement

---

## Reference anchors — use ONE per prompt

### DPs
- **Roger Deakins** — moody naturalism, soft practicals (Sicario, 1917, Blade Runner 2049)
- **Emmanuel Lubezki** — natural light, long takes (The Revenant, Birdman)
- **Hoyte van Hoytema** — anamorphic depth (Oppenheimer, Dunkirk, Interstellar)
- **Greig Fraser** — sculpted shadow (Dune, The Batman)
- **Bradford Young** — low-light skin tones (Arrival, Selma)

### Directors
- **Villeneuve** — scale + stillness
- **Fincher** — rigid framing, cool palette
- **Malick** — magic hour
- **Refn** — neon and dread
- **Nolan** — IMAX scale

### Films (single anchors)
- Blade Runner 2049 — neon + rain
- Dune: Part Two — desert scale
- Sicario — oppressive stillness
- Drive — neon noir
- The Batman — sodium-orange
- Arrival — cool blue melancholy
- Joker (2019) — urban rot
- Oppenheimer — high-contrast monochrome
- Moonlight — intimate blue
- Uncut Gems — frenzy in neon

### Photography (for stills)
- Gregory Crewdson — suburban dread, tableau
- Todd Hido — liminal night
- Alec Soth — American quiet
- Peter Lindbergh — monochrome portrait

---

## Negative-prompt bank

Use only when a specific artifact keeps appearing.

cartoon · illustration · plastic skin · oversaturated · HDR-look · blown highlights · crushed blacks · warped hands · duplicated limbs · text artifacts · watermark · low-resolution · amateur · cluttered background · CGI sheen · uncanny eyes · lifted shadows · washed out · soap-opera look

---

## Assembly hints (Higgsfield → CapCut / DaVinci)

- Cut on motion, not on line endings.
- Hold first frame of each shot for 6–10 frames before motion starts — gives the viewer a half-beat to parse.
- End every shot on stillness (the end-state) so cuts feel deliberate.
- Color: crush blacks to near-zero, lift midtones slightly, desaturate globals 10–15%, keep skin warm.

---

## Template — drop-in shot prompt

```
SHOT [N] — [timecode] — [tool]
Prompt:
Shot on [camera + stock], [lens], [move] on [subject],
[lighting], [palette], inspired by [ONE reference],
[subject] [action] and [end-state].
Negative (only if needed): [artifact].
```
