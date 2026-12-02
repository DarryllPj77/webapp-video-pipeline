# Web App Video Pipeline

Turn any web app into a narrated tutorial, demo or promo video using **Claude Code** and free tools.

```
Storyboard → Script → Voiceover → Screen capture → Remotion build → Preview → Render
```

| Stage | Tool | Cost |
|---|---|---|
| Story and flow | `video-storyboarding` skill | Free |
| Narration script | `tts-script-writer` skill | Free |
| Voice choice and voiceover | `iopho-voiceover-tts` + Edge TTS | Free |
| Capture the app | Playwright plugin | Free |
| Zooms, callouts, transitions | Remotion skills + `prompts/05-build.md` | Free |
| Build and render | Remotion plugin | Free |
| Captions | `remotion-captions` | Free |
| Post-processing | FFmpeg | Free |
| *Optional upgrade* | ElevenLabs MCP (better voices) | Free tier |

---

## Repository layout

```
webapp-video-pipeline/
├── README.md              ← you are here (quick start)
├── docs/
│   ├── PLAN.md            ← the full 4-phase plan
│   ├── GUIDE.md           ← detailed how-to, troubleshooting, tips
│   ├── USE-WITH-YOUR-APP.md ← set up inside an existing app; run manually with Claude Code or Codex
│   └── AGENT-SETUP-PROMPT.md ← copy-paste prompts so Claude Code / Codex sets it up for you
├── prompts/               ← copy-paste prompts for each step in Claude Code
├── skills/
│   └── video-storyboarding/ ← bundled skill (removed upstream; MIT, credited)
├── templates/
│   └── brand.md           ← brand + voice settings template
└── scripts/
    ├── setup.ps1          ← one-time setup (checks tools, creates app-videos/)
    ├── audition-voices.ps1← makes Edge TTS voice samples
    └── post-process.ps1   ← FFmpeg helpers (compress, 9:16, thumbnail)
```

---

## Let your AI agent do it (Claude Code or Codex)

Open your agent **inside your existing app's folder** and paste the prompt from
**[docs/AGENT-SETUP-PROMPT.md](docs/AGENT-SETUP-PROMPT.md)**. The agent will:

1. clone this kit,
2. read your app (how to start it, URL, pages, test accounts),
3. set up `video\` inside your app (asking before every install),
4. verify everything, and
5. write **`video\VIDEO-SETUP.md`** — a manual guide made for *your* project, with real
   commands and the 7 video prompts already filled in.

Already set up? Use **Prompt D** in the same doc to auto-fill `brand.md` (real colors,
fonts, logo from your app) and create ready-to-paste prompts in `video\prompts\filled\`.
Not sure it's all working? **Prompt E** checks tools, project, skills, brand, prompts and
git, and gives a **READY / NOT READY** verdict without changing anything.

---

## Already have an app? (recommended)

Put the video project in a `video\` folder inside your app and run everything from
your own terminal:

```powershell
# 1. keep it out of your app's git
cd "E:\Path\To\MyApp"
Add-Content .gitignore "`n# Demo video project`nvideo/"

# 2. set up the video project (answer the prompts)
powershell -ExecutionPolicy Bypass -File "C:\Path\To\webapp-video-pipeline\scripts\setup.ps1" -ProjectPath "E:\Path\To\MyApp\video"

# 3. terminal 1: run your app as usual (npm run dev, dotnet run, ...)
# 4. terminal 2: open your agent in the video folder
cd "E:\Path\To\MyApp\video"
claude        # Claude Code
# codex       # or Codex (see the Codex section of the guide first)
```

Then paste `video\prompts\01` → `07` one at a time.

👉 Full manual walkthrough, setup answers, and **Claude Code vs Codex** details:
**[docs/USE-WITH-YOUR-APP.md](docs/USE-WITH-YOUR-APP.md)**

---

## Quick start (Windows / PowerShell)

### 1. Install prerequisites (once)

- [Node.js LTS](https://nodejs.org) (18+)
- [Python 3.10+](https://www.python.org/downloads/) — tick **"Add to PATH"**
- [FFmpeg](https://www.gyan.dev/ffmpeg/builds/) — or `winget install Gyan.FFmpeg`
- [Claude Code](https://claude.com/claude-code)

### 2. Clone and run setup

```powershell
git clone https://github.com/DarryllPj77/webapp-video-pipeline.git
cd webapp-video-pipeline
powershell -ExecutionPolicy Bypass -File .\scripts\setup.ps1
```

To keep the heavy video project somewhere else (e.g. off a OneDrive-synced Desktop):

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\setup.ps1 -ProjectPath "E:\Projects\app-videos"
```

Pass the same `-ProjectPath` to `audition-voices.ps1` later.

The setup script checks your tools, creates the Remotion project in `app-videos/`,
installs `edge-tts`, copies `brand.md` into it, and **asks before installing each
community skill**. Skills are installed **per project** (`app-videos\.claude\skills\`),
so they only load when you run Claude Code inside `app-videos` — review each skill's
`SKILL.md` on GitHub first.

### 3. Pick your voice

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\audition-voices.ps1
```

Listen to the files in `app-videos/audition/`, then write your choice into
`app-videos/brand.md` (voice + rate).

### 4. Make a video

1. Start the web app you want to film (e.g. `npm run dev` → `http://localhost:3000`).
2. Open Claude Code in the project:
   ```powershell
   cd app-videos
   claude
   ```
3. Run the prompts in [`prompts/`](prompts/) **in order** (01 → 07), approving each step:

| Step | Prompt file | Output |
|---|---|---|
| 1 | [`01-storyboard.md`](prompts/01-storyboard.md) | `storyboard.md` |
| 2 | [`02-script.md`](prompts/02-script.md) | `script.md` |
| 3 | [`03-voiceover.md`](prompts/03-voiceover.md) | `public/audio/` |
| 4 | [`04-capture.md`](prompts/04-capture.md) | `public/screens/` |
| 5 | [`05-build.md`](prompts/05-build.md) | Remotion composition |
| 6 | [`06-preview.md`](prompts/06-preview.md) | Studio preview + fixes |
| 7 | [`07-render.md`](prompts/07-render.md) | `out/*.mp4` |

Expect about 1–2 hours per video the first few times.

👉 Full walkthrough, troubleshooting and tips: **[docs/GUIDE.md](docs/GUIDE.md)**

---

## Safety rules

- Keep `app-videos/` free of personal files, `.env` files and API keys.
- Use **test accounts only** when Playwright browses your app.
- Screen recording runs in a **private browser window** (fresh Playwright context: no
  cookies, saved logins, history or extensions; discarded afterwards).
- Keep Claude Code permission prompts **on** — read what each step will do before approving.
- Review every community skill's `SKILL.md` before installing it.

## Phase 4 — automate

After 1–2 successful videos, combine the seven prompts into one custom skill so any
web app needs a single prompt:

> Make a [tutorial/demo/promo] video for [URL] covering [flows].

See [docs/PLAN.md](docs/PLAN.md#phase-4-automate-after-12-successful-videos).
