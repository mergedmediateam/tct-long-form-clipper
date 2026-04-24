# Notion — Clip page structure

Every clip gets its own page under the Clips DB, linked to its parent Source Video via the `Source` dual relation.

## Page title

`[Episode arc] — [First strong line from the clip]`

Example: `Sweetie arc — It pours steel in my backbone`

## Page body (in order)

### ## 🎬 Video
- HTML `<video src="..."/>` tag pointing at the Drive share URL for `[clip-slug]_final.mp4`
- Plain-text link to the clip folder on Drive

### ## 🖼️ Portadas — Mira draft
HTML table with columns `#`, `Portada`, `Elegida`:

| # | Portada | Elegida |
|---|---------|---------|
| 1 | [thumb_01](https://drive.google.com/open?id=...) | ☐ |
| 2 | [thumb_02](https://drive.google.com/open?id=...) | ☐ |
| 3 | [thumb_03](https://drive.google.com/open?id=...) | ☐ |
| 4 | [thumb_04](https://drive.google.com/open?id=...) | ☐ |

Use `☐` (U+2610) and `☑` (U+2611) — NOT ⬜/✅ emoji (those render invisibly in Notion tables on some fonts).

Below the table, plain-text links to `Mira draft/` and `Ready to go/` folders.

### ## Production notes
- Source episode + timestamp range
- Render path (Hyperframes project name)
- Caption font confirmed: Inter Bold
- Ambient track used (if any) — title + source (Envato/Artlist) + gain

### ## Verbatim caption text
Word-for-word transcript of what the speaker says in the clip. Matches exactly what was burned into the video.

### ## IG Description
The generated Instagram post copy (Step 6). Editable. Must stay under 2,200 chars.

### ## Review checklist
- [ ] Clip duration ≤ 50s
- [ ] Wordmark top-center, 3–5% from top
- [ ] Captions word-by-word, 65–70% down canvas
- [ ] Captions verbatim (matches transcript exactly)
- [ ] Ambient audio: added / skipped (decision logged above)
- [ ] Thumbnail picked (☑)
- [ ] IG Description passes the "first 125 chars" test
- [ ] File moved to `Ready to go/`

## Row properties (Clips DB)

| Property | Value |
|----------|-------|
| Name | Clip title |
| Source | Relation → parent Source Video |
| Status | `Draft` → `In Review` → `Ready` → `Published` |
| Duration | Clip length in seconds |
| Episode | Rollup from Source |
