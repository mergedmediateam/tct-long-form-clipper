# TCT Long-Form Clipper — Skill Package

Complete skill for running the 7-step TCT clip pipeline from any laptop with Claude Code.

---

## ⚠️ ACCESS REQUIREMENTS — READ BEFORE INSTALL

This skill expects the operator (you, on your laptop) to have **active login sessions** to the following. The skill does NOT carry any credentials — each person signs in with their own accounts.

### Required Google / Drive access
- **Google account with read + write access** to the TCT Drive folder tree, owned by `mergedmediateam@gmail.com`.
- Specifically: read/write on `tct/vertical/togo/` and all subfolders.
- If you don't have access, ask the Drive owner to share the folder with your Google account before running the skill.

### Required Notion access
- Notion account invited to the **🎬 TCT Clips** workspace.
- Must be able to read/write both the **Source Videos** DB and the **Clips** DB (IDs in `references.md`).

### Required third-party tool accounts
| Tool | Why | Required? |
|------|-----|-----------|
| Opus.pro | Clip extraction | Required |
| Hyperframes | Burned captions + ambient | Required |
| Higgsfield | AI thumbnails | Required |
| Envato Elements | Ambient audio library | Required if doing Step 4 |
| Artlist | Alternative ambient library | Alternative to Envato |

Each operator logs into these in their own Chrome profile before running the skill. Sessions stay in your browser — nothing syncs between laptops.

---

## 🔄 Using your own accounts instead

If you want to run this pipeline against **a different Google Drive account, different Notion workspace, or different TCT-equivalent brand**, edit two files after install:

1. **`references.md`** — replace every Notion DB ID and Drive folder ID with yours.
   - Notion: create equivalents of the `Source Videos` and `Clips` databases (see `templates/notion-clip-page.md` for structure), copy the new IDs in.
   - Drive: point the Drive folder IDs at your own `[brand]/vertical/togo/` equivalent.

2. **`brand.md`** — replace palette, fonts, and wordmark placement with your brand's values.

The workflow logic in `SKILL.md` and the prompts in `prompts/` stay identical — only the references and visual identity change.

---

## What's inside

```
tct-long-form-clipper/
├── SKILL.md              ← main skill (read every run)
├── SETUP.md              ← one-time install checklist
├── README.md             ← this file
├── brand.md              ← TCT colors, fonts, caption rules
├── references.md         ← Notion IDs, Drive paths, rclone remote
├── overview.pdf          ← 11-slide pipeline deck
├── prompts/
│   ├── opus-clip-selection.md
│   ├── hyperframes-captions.md
│   ├── ambient-audio.md
│   ├── higgsfield-thumbnail.md
│   └── ig-description.md
├── templates/
│   └── notion-clip-page.md
└── related-skills/
    ├── viral-reel-pipeline/   ← end-to-end reel pipeline
    ├── video-analyzer/        ← transcription + analysis
    ├── script/                ← dense punchy scripts
    └── publish/               ← captions/posting framework
```

## Quick start (on a new laptop)

1. Unzip `tct-long-form-clipper.zip` into `~/.claude/skills/` (or the Windows equivalent — see SETUP.md).
2. Unzip each folder in `related-skills/` into the same `~/.claude/skills/` parent.
3. Follow `SETUP.md` step-by-step — install MCPs, configure rclone, log into services.
4. Restart Claude Code.
5. Test: *"Run tct-long-form-clipper on this video: [link or path]"*

## Invocation triggers

Claude Code will auto-invoke this skill when the user:
- Provides a long video (30+ min) and asks to clip it
- Says "clip," "make reels from," "make shorts from" a video
- Drops a video into the `tct/vertical/togo/` Drive folder
- Explicitly asks to "run the TCT clipper"

## Contacts / ownership

- Workflow owner: Alvar
- Drive owner: `mergedmediateam@gmail.com`
- Notion workspace: TCT Clips

## Version

v1.0 — 2026-04-24. Based on the canonical 7-step pipeline.
