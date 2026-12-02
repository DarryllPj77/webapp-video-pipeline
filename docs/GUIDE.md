# Usage Guide

A step-by-step walkthrough of using this pipeline, from a blank machine to a finished MP4.

> **Setting it up inside an app you already have, or using Codex instead of Claude Code?**
> See **[USE-WITH-YOUR-APP.md](USE-WITH-YOUR-APP.md)**.
> Want your agent to do the setup for you? See **[AGENT-SETUP-PROMPT.md](AGENT-SETUP-PROMPT.md)**.

---

## 0. Before you start

**Where to keep the project.** If your Desktop is synced by OneDrive, `node_modules/`
and rendered videos will be uploaded constantly. Either:

- pause OneDrive sync while you work, **or**
- put the **video project** somewhere else with `-ProjectPath` (recommended), e.g.
  `.\scripts\setup.ps1 -ProjectPath "E:\Projects\app-videos"` — the kit can stay on
  the Desktop, only the heavy project moves.

**What lives where.**

| Folder | Committed to git? | Purpose |
|---|---|---|
| `docs/`, `prompts/`, `templates/`, `scripts/` | ✅ yes | The reusable kit |
| `app-videos/` | ❌ no (git-ignored) | Your Remotion project, audio, screens, renders |

`app-videos/` is created by `setup.ps1` — next to the kit by default, or wherever
`-ProjectPath` points. Inside the kit it's git-ignored, so you never accidentally
push large videos, test-account details, or keys.

> In the rest of this guide, `app-videos` means your project folder, wherever you put it.

---

## 1. One-time setup

### 1.1 Prerequisites

```powershell
winget install OpenJS.NodeJS.LTS
winget install Python.Python.3.12
winget install Gyan.FFmpeg
```

Close and reopen the terminal afterwards so `node`, `python` and `ffmpeg` are on PATH.

### 1.2 Run the setup script

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\setup.ps1
```

It will:

1. Check `node`, `npm`, `python`, `ffmpeg`, `claude` and tell you what's missing.
2. Run `npx create-video@latest app-videos` (pick the **Blank** or **Hello World** template when asked).
3. Run `npm install` and `pip install edge-tts`.
4. Copy `templates/brand.md` → `app-videos/brand.md` and the prompts into `app-videos/prompts/`.
5. Ask **y/n for each community skill** and install it **into this project only**
   (`app-videos\.claude\skills\`). Skills already in the project are skipped.

> 🔍 **Review skills first.** Open each repo and read its `SKILL.md`:
> - `skills/video-storyboarding/SKILL.md` in this kit (video-storyboarding — originally from
>   yonatangross/orchestkit, MIT; removed upstream, so the kit bundles a copy)
> - https://github.com/jarmen423/skills (tts-script-writer)
> - https://github.com/iopho-team/iopho-skills (iopho-voiceover-tts)
>
> (`walkthrough-video` from jezweb/claude-skills was in the original plan but no longer
> exists upstream. The Remotion skills handle zooms, callouts and transitions instead.)
>
> Look for: unexpected network calls, commands that delete files, or requests for keys.

#### Where skills are installed

| Scope | Folder | Works in |
|---|---|---|
| **Project (what setup uses)** | `app-videos\.claude\skills\<name>\` | Only when you run `claude` inside `app-videos\` |
| Global | `%USERPROFILE%\.claude\skills\<name>\` | Every workspace |

Project scope keeps community skills out of your other projects, so a bad skill
can only affect `app-videos`.

- **Check project skills:** `Get-ChildItem app-videos\.claude\skills`
- **Check global skills:** `Get-ChildItem $env:USERPROFILE\.claude\skills`
- **Remove a skill:** delete its folder, then restart Claude Code.
- **Use the skills in another project:** run the same `npx skills add ...` commands
  from inside that project's folder (without `-g`).
- **Plugins** (`/plugin`, e.g. Playwright): choose **Project** scope while inside `app-videos`.
- `video-storyboarding` may already be installed globally on your machine — the
  setup script tells you if so. To make it project-only, delete the global folder
  and install it again from inside `app-videos`.

> ⚠️ If a skill shows up in the global folder instead of the project one, the installer
> ignored the current folder — move its folder into `app-videos\.claude\skills\`.

Flags:

```powershell
.\scripts\setup.ps1 -SkipSkills      # don't install community skills
.\scripts\setup.ps1 -ProjectName demo-videos   # different folder name (next to the kit)
.\scripts\setup.ps1 -ProjectPath "E:\Projects\app-videos"   # project anywhere you like
```

**Answers for the create-video questions:**

| Question | Answer |
|---|---|
| Choose a template | **Blank** |
| You are already inside a Git repo… continue? | **Yes** (only appears when the project is inside the kit) |
| Add agent skills? | **Skip** — the Remotion plugin already has them |
| Open in editor? | **No** |
| Lands you at a new `C:\...\app-videos>` prompt | type **`exit`** to let setup continue |

If `npm install` fails with `ENOENT` / "seems to be corrupted", run `npm cache verify`
and run setup again (it skips steps that are already done).

### 1.3 Plugins inside Claude Code

```powershell
cd app-videos
claude
```

Then inside Claude Code:

- `/plugin` → add **Playwright** (publisher: Microsoft only) with **Project** scope. Confirm **Remotion** is listed.
- `/mcp` → confirm the servers are connected.
- Ask: *"List the skills you have available"* — you should see the four skills above plus `remotion-*`.

---

## 2. Brand and voice (one-time)

### 2.1 Fill in `brand.md`

Edit `app-videos/brand.md`: colors (hex), fonts, logo path (put the file in
`app-videos/public/brand/`), intro/outro style, caption style.

### 2.2 Audition voices

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\audition-voices.ps1
# custom line / rate:
.\scripts\audition-voices.ps1 -Text "Welcome to TaskFlow. Let's build your first board." -Rate "+5%"
```

Samples land in `app-videos/audition/`. Play them, then set in `brand.md`:

```
voice: en-US-JennyNeural
rate: +0%
```

See all voices: `edge-tts --list-voices`.

---

## 3. Making a video

### 3.1 Prepare

1. **Start the target app** (e.g. `npm run dev`) and note its URL.
2. **Create a test account** in that app with fake demo data. Never film your real account.
3. Decide: **type** (tutorial / demo / promo), **length** (30 s, 60 s, 2 min…),
   **audience**, and the **flows** to show (e.g. sign up → create project → invite teammate).

### 3.2 Run the 7 prompts

Open `claude` in `app-videos/`, then paste each prompt from `prompts/`,
replacing the `[brackets]`. **Approve one step at a time** and read the output before moving on.

| # | Prompt | Check before continuing |
|---|---|---|
| 1 | `01-storyboard.md` | Scenes and timing make sense; total length is right |
| 2 | `02-script.md` | Read it out loud — natural? correct product terms? |
| 3 | `03-voiceover.md` | Listen to every clip in `public/audio/` |
| 4 | `04-capture.md` | Screens in `public/screens/` show the right state, no personal data. Recorded in a **private browser window** (fresh Playwright context) — no bookmarks, extensions or saved logins visible |
| 5 | `05-build.md` | Composition registered in `src/Root.tsx` |
| 6 | `06-preview.md` | Scrub through Studio at `http://localhost:3000` — fix sync, typos, zooms |
| 7 | `07-render.md` | `out/*.mp4` plays; audio in sync |

### 3.3 Post-processing (optional)

```powershell
.\scripts\post-process.ps1 -InputFile app-videos\out\video.mp4 -Compress      # smaller file for web
.\scripts\post-process.ps1 -InputFile app-videos\out\video.mp4 -Thumbnail 3   # PNG at 3 s
.\scripts\post-process.ps1 -InputFile app-videos\out\video.mp4 -Vertical      # quick 9:16 crop
```

For a *proper* 9:16 version (re-laid-out, not cropped), ask for it in prompt 07 instead.

---

## 4. Troubleshooting

| Problem | Fix |
|---|---|
| Typing doesn't reach an installer picker | Run setup in your own PowerShell window, click inside it first; or Esc / Ctrl+C and rerun setup |
| `npm install` fails with `ENOENT` / "corrupted" | `npm cache verify`, then rerun setup |
| `edge-tts` not found | `python -m pip install edge-tts`, then reopen terminal. Or run `python -m edge_tts ...` |
| `ffmpeg` not found | `winget install Gyan.FFmpeg`, reopen terminal |
| Script blocked: "running scripts is disabled" | Use `powershell -ExecutionPolicy Bypass -File ...` |
| Playwright can't open browser | In `app-videos`: `npx playwright install chromium` |
| Audio and visuals drift apart | Ask Claude: *"Recompute each scene's duration from the actual audio file length using `getAudioDurationInSeconds`"* |
| Render is very slow | Render at lower concurrency or test with `--frames=0-300` first |
| Captions out of sync | Ask Claude to regenerate captions from the audio with `remotion-captions` (Whisper) |
| OneDrive "files in use" errors | Pause OneDrive or move the project to a non-synced folder |

---

### npm audit warnings

After `npm install` you may see:

```
6 high severity vulnerabilities
To address all issues (including breaking changes), run:
  npm audit fix --force
```

**What it is:** a single issue in **`ws`** (the WebSocket library) — *"Memory exhaustion
DoS via unbounded automatic pong responses"*. npm counts it once for `ws` and once for
every Remotion package that depends on it:

| Package | Why listed |
|---|---|
| `ws` | the actual issue |
| `@remotion/cli`, `@remotion/bundler`, `@remotion/renderer`, `@remotion/studio`, `@remotion/studio-server` | depend on `ws` |

**Is it a risk?** Not for this pipeline. `ws` is how Remotion Studio talks to your browser
**on your own PC**. Exploiting it needs Remotion to connect to a malicious server; the
video project never runs as a public website.

**Don't run `npm audit fix --force`.** Its "fix" is to **downgrade to `@remotion/cli@3.0.23`**
(a years-old major version), which breaks the project and the prompts.

**The right fix:** update Remotion when it ships a patched `ws`:

```powershell
npx remotion upgrade
```

Check details any time with `npm audit`.

---

## 5. Tips

- **Short scenes win.** 4–8 seconds per scene; one idea per scene.
- **Fix the script, not the video.** Most problems are cheaper to fix at step 2.
- **Reuse.** Keep good `storyboard.md`/`script.md` files as examples for the next video.
- **Version renders.** `out/taskflow-demo-v1.mp4`, `-v2`, … so you can compare.
- **Better voices later.** Swap Edge TTS for the ElevenLabs MCP (free tier) in step 3 —
  keep the API key in an environment variable, never in a file inside `app-videos/`.

---

## 6. Phase 4 — one-prompt videos

Once you've made 1–2 videos with this flow, ask Claude Code (with the `skill-creator`
skill) to package `prompts/01`–`07` plus `brand.md` into a custom skill, e.g.
`webapp-video`. Then a whole video is:

> Make a demo video for http://localhost:3000 covering sign-up and creating a first project, 60 seconds, for new users.
