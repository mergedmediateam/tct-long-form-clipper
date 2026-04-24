# UGC Mode — Product Promo Playbook (2026)

When the brief is "promote this product" and the aesthetic should feel authentic (not a brand film), run UGC mode. Different hooks, different lighting, different structure from the cinematic brand-film default.

---

## UGC vs Cinematic — pick the lane

| Signal | UGC mode | Cinematic mode |
|---|---|---|
| Goal | Convert / sell | Saves, shares, identity |
| Actor | "Real user" | Mood / product as hero |
| Lighting | Window, mixed temp, slight grain | Controlled, chiaroscuro |
| Framing | Handheld, imperfect, off-center | Composed, deliberate |
| Length | 15–30s | 30–60s |
| Hook style | Question / pain / transformation | Manifesto / negation / philosophical |
| Tools | Nano Banana (consistent actor) → Seedance 2.0 selfie | Midjourney → Higgsfield / Kling |

---

## The 6 UGC formats that sell in 2026

| Format | Skeleton | Length |
|---|---|---|
| **Testimonial 2.0** (unscripted-feeling) | Visual hook → honest opinion → specific result → casual CTA | 30s |
| **Before/After** | Problem state → product brief → after state → one-line why | 15–30s |
| **Unboxing / ASMR** | Hands + package → slow reveal → product demo → tagline | 30s |
| **POV / plot-twist** | Viral-looking moment → pivot to product → resolution | 15s |
| **GRWM / day-in-life** | Routine in motion → product used naturally → side-note endorsement | 30–60s |
| **Problem-solution** | Viewer's pain in 2s → product as answer → proof clip | 30s |

---

## UGC hook patterns (first 3s, 80% decide here)

Different from `hooks.md` — UGC wins with pain-identification, not manifesto.

1. **Question:** "Why did nobody tell me about this?"
2. **Pain point:** "I've tried everything for [problem]…"
3. **Transformation:** show after-state first → "here's how"
4. **Social proof:** "Bought this because [creator] wouldn't stop posting about it"
5. **Visual pattern-interrupt:** unexpected object, close-up, or motion
6. **POV plot-twist:** looks like a vlog, pivots to product at ~5s
7. **Confession:** "Honestly didn't think this would work…"
8. **Result-first:** show the after, then "two weeks. that's it."

---

## Real-user signals (vs ad-look)

Lighting + framing tropes that signal "not a paid ad":

- **Handheld micro-sway**, not gimbal
- **Window light**, mixed color temperature, slight grain
- **Wardrobe:** hoodie, tee, messy bun — no stylist look
- **Framing:** imperfect, head slightly off-center, phone-held arm visible
- **Micro-imperfections:** blink, hesitation, laugh, breath, tongue-click, brief side glance
- **Phone-front-camera compression look** — not ARRI
- **Location:** real bathroom, kitchen, car, bedroom — not studio

---

## UGC script structure (30s)

Override the cinematic HTRMC with the UGC version:

| Beat | Time | What goes here |
|---|---|---|
| **Hook** | 0–3s | Pain / question / transformation (UGC hook, not manifesto) |
| **Context** | 3–8s | Why it matters to the viewer. Relatable specificity. |
| **Product intro** | 8–15s | Show product once. Brand name once. No logo abuse. |
| **Proof / demo** | 15–22s | Application, result, before/after, or testimonial moment |
| **Casual CTA** | 22–30s | "Link in bio" / "Code GLOW." One line, no pressure |

Keyword-CTA still works in UGC — just frame it casually ("Comment X for the brand") instead of manifesto-style.

---

## Consistent-character UGC — the whole workflow

The hardest part of AI UGC: same "actor" across 6 shots without face drift.

**Step 1 — build the actor (Nano Banana Pro, once):**
```
Portrait of [descriptor: 28yo woman, olive skin, shoulder-length brown hair,
small nose stud], neutral expression, soft window light, cream background,
headshot, shot on 85mm, shallow DOF, photoreal.
```
Save as `actor.jpg`. Lock the descriptor string.

**Step 2 — storyboard stills (Nano Banana 2, batch):**
Generate one still per shot. In every prompt:
- Load `actor.jpg` as reference
- Repeat the descriptor string verbatim
- Describe only the new location / pose / product interaction

**Step 3 — animate (Seedance 2.0, per shot):**
- Feed the still as image input
- Also pass `actor.jpg` as an extra reference (Seedance accepts 9)
- Prompt = motion-only description
- Put dialogue in quotes → native lip-sync

---

## 30s UGC skincare serum — reference build

**Product:** "Lumen Glow Vitamin C Serum" • **Actor:** 28yo woman, olive skin, shoulder-length brown hair, small nose stud

### Shot 1 (0–5s) — Hook: bathroom mirror
- **Nano Banana:** `[Ref: actor.jpg] Same woman in soft-lit bathroom, morning, looking into mirror with frustrated expression, holding skin, no makeup, window light, 9:16, shot on iPhone 15 Pro front camera look, slight grain.`
- **Seedance motion:** `Selfie handheld, she tilts head, exhales, says to camera: "Okay my skin is NOT okay right now." Micro head shake, small frustrated smile. Natural blink. Vertical 9:16.`
- **VO:** "Okay my skin is NOT okay right now."

### Shot 2 (5–10s) — Product intro
- **Nano Banana:** `[Ref: actor.jpg + serum.jpg] Same woman holds amber glass serum bottle labeled exactly "LUMEN GLOW" at eye level, bright kitchen window light, close-up, product sharp, face soft focus behind.`
- **Seedance:** `Slow push-in on bottle, she rotates label toward camera, says: "So I tried this vitamin C serum." Natural hand movement, steady grip.`
- **VO:** "So I tried this vitamin C serum."

### Shot 3 (10–16s) — Application
- **Nano Banana:** `[Ref: actor.jpg] Overhead shot of same woman's hand, dropper releasing three amber drops into palm, soft diffused light, warm wood countertop, macro detail, 9:16.`
- **Seedance:** `Macro lock, three drops fall from dropper into palm, slight ripple, cut to: she pats serum onto cheek, content smile. [00:00-00:03] drops falling [00:03-00:06] cheek application.`
- **VO:** "Three drops, morning and night."

### Shot 4 (16–22s) — Proof / before-after
- **Nano Banana:** `Split composition, left half: [ref: actor.jpg] dull tired skin, right half: same woman glowing fresh skin, identical framing and wardrobe, clean editorial photo, soft studio light.`
- **Seedance:** `Static shot, subtle wipe transition left-to-right at 2s, her expression shifts from neutral to small confident smile on the reveal side.`
- **VO:** "Two weeks. That's it."

### Shot 5 (22–27s) — Testimonial beat
- **Nano Banana:** `[Ref: actor.jpg] Close-up selfie angle, same woman leaning toward camera, golden hour window light, small genuine smile, natural skin visible, 9:16, iPhone front-camera look.`
- **Seedance:** `Selfie handheld with micro sway, she leans in, speaks: "Honestly didn't expect it to work this fast." Quick laugh, breaks eye contact, looks back.`
- **VO:** "Honestly didn't expect it to work this fast."

### Shot 6 (27–30s) — CTA hero
- **Nano Banana:** `Hero product shot: "LUMEN GLOW" amber bottle centered on cream textured background, soft morning light, bold serif text top reading exactly: "LUMENGLOW.CO — 20% OFF WITH CODE GLOW", minimalist, 9:16, 4K.`
- **Seedance:** `Static hero, subtle bottle rotation 5 degrees, gentle light bloom across label. No dialogue. [00:00-00:03] hold.`
- **VO (overlay):** "Link in bio. Code GLOW."

**Brand mention rule:** product name spoken ONCE, in Shot 2 (trust-building middle). Never in the hook. Burn the brand + CTA on screen only in the final shot.

---

## UGC anti-patterns (kill on sight)

- Studio lighting on a "real user" testimonial
- Gimbal-smooth motion in selfie shots
- Over-produced wardrobe / makeup
- Brand name in the first 3 seconds (kills trust)
- More than one sentence of dialogue per shot
- Generic stock-looking locations
- Voiceover that sounds scripted — prompt for hesitation + breath
