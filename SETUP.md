# TCT Long-Form Clipper — Setup (one-time, per laptop)

Run this checklist once on any new device before invoking the skill.

---

## 1. Install the skill

Unzip `tct-long-form-clipper.zip` into your Claude Code skills directory:

- **Windows:** `%USERPROFILE%\.claude\skills\tct-long-form-clipper\`
- **Mac/Linux:** `~/.claude/skills/tct-long-form-clipper/`

Restart Claude Code. Confirm the skill appears in `/skills` or by asking: "do you have the tct-long-form-clipper skill available?"

Also unzip the bundled related skills from `related-skills/` into the same parent `skills/` folder:
- `viral-reel-pipeline`
- `video-analyzer`
- `script`
- `publish`

---

## 2. Install Claude Code MCPs

### Notion MCP (required)
Connect Notion in Claude Code settings → MCP Servers. Authenticate with an account that has access to the TCT workspace (see `references.md` for the workspace / database IDs).

### Chrome MCP / Claude in Chrome (required)
Install the "Claude in Chrome" browser extension in your main Chrome profile. This is how the skill drives Hyperframes and Higgsfield (neither has a public API).

### scheduled-tasks MCP (optional)
Useful if you want to automate the Drive watcher trigger.

---

## 3. Install CLI dependencies

### rclone (for Drive uploads/downloads)
- Install via winget on Windows: `winget install Rclone.Rclone`
- Install via brew on Mac: `brew install rclone`

Configure the `gdrive` remote:
```bash
rclone config
# → n (new remote)
# → name: gdrive
# → storage: drive
# → scope: drive (full access)
# → authenticate in browser with the TCT Drive account
```

Verify: `rclone lsd gdrive:` should list your Drive root.

### Node.js (for PDF/deck generation, optional)
- Install Node 20+ from nodejs.org
- `npm install -g pptxgenjs` if you want to regenerate the overview deck

### LibreOffice (optional, for PDF preview generation)
- Windows: `winget install TheDocumentFoundation.LibreOffice`
- Mac: `brew install --cask libreoffice`

### FFmpeg + Whisper (for local transcription)
- FFmpeg: `winget install Gyan.FFmpeg` (Windows) / `brew install ffmpeg` (Mac)
- Whisper: `pip install openai-whisper` (or use `faster-whisper` for speed)

---

## 4. Accounts required

Each operator uses their own login — the skill does NOT carry credentials. Sessions stay in your browser.

| Service | Used for | Login required |
|---------|----------|----------------|
| **Opus.pro** | Long-video clip extraction (Step 2) | Yes |
| **Hyperframes** | Burned captions + ambient (Steps 3–4) | Yes |
| **Higgsfield** | Thumbnails (Step 5) | Yes |
| **Envato Elements** | Ambient audio source (Step 4) | Yes (or share via team) |
| **Artlist** | Ambient audio source (Step 4) | Yes (or share via team) |
| **Notion** | Review + publish queue (Step 7) | Yes, with TCT workspace access |
| **Google Drive** | File storage (all steps) | Yes, access to `mergedmediateam` Drive or equivalent |

Stay logged into each in your main Chrome profile before invoking the skill.

---

## 5. Fonts

Install **Inter** (all weights) on the system. Used for both burned captions and any generated brand assets.
Download: https://fonts.google.com/specimen/Inter

---

## 6. Sanity check

Once setup is done, test with a 5-minute clip:

1. Drop `test.mp4` into `tct/vertical/togo/test-run/` on Drive.
2. Invoke the skill: *"Run the tct-long-form-clipper on this video."*
3. Confirm: Source Video row appears in Notion → at least one clip extracted → captions render in Hyperframes → 4 thumbs in Higgsfield → IG Description generated → Clip page created in Notion.

If any step fails, check `references.md` first (IDs may have changed) before debugging deeper.
