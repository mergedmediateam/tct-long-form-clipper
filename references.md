# References — Notion + Drive

IDs as of 2026-04-24. Update this file if any are renamed or moved.

## Notion

- **Main page** 🎬 TCT Clips: `34b2d946-4afc-818e-a713-ed93e88e71ff`
  https://www.notion.so/34b2d9464afc818ea713ed93e88e71ff

- **Source Videos** database: `345c836f3dc74d0ebeaadd5a7917434b`
  Data source: `072bff9a-6a0a-4bb7-b18a-49c4f46a6c3f`

- **Clips** database: `6693327875624a3dbc739dfe133a00a8`
  Data source: `c56d0238-f3bd-4c03-8f49-5f89197ff56d`
  `Source` property is a dual relation to Source Videos (synced as `Clips` on the Source side).

## Drive

Owner: `mergedmediateam@gmail.com`

| Folder | ID |
|--------|-----|
| `tct/` | `1XsGKlpjFwph_Pka9MUynI9GH9yOEXs8A` |
| `tct/vertical/` | `1MQ6LmRulyNcqJxXoshrN0n8XaGFkzdFm` |
| `tct/vertical/togo/` | `1FnaZfNcb3uzgMVvhbU2MX2ty3BXIa1cV` |

Episode folders live under `togo/` as `[episode-slug]/`. Each clip under an episode lives at `[episode-slug]/clips/[clip-slug]/` and contains:

```
[clip-slug].mp4           ← master at folder root
Mira draft/               ← 4 Higgsfield thumbnail candidates
Ready to go/              ← approved assets (after review ☑)
```

## rclone

Remote name: `gdrive` (OAuth as `mergedmediateam`, configured per-operator — see SETUP.md).

Upload a file to a specific folder ID:
```bash
rclone copy local.mp4 gdrive: --drive-root-folder-id <FOLDER_ID>
```

Get a share link:
```bash
rclone link gdrive:filename.mp4 --drive-root-folder-id <FOLDER_ID>
```
