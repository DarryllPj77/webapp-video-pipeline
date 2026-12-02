# Use the Pipeline With Your Own App

How to set the pipeline up **inside an app you already have** and run every step
**manually** in your own terminal, with **Claude Code** or **Codex**.

> Prefer to let your agent do the setup and write a guide for your project?
> Use **[AGENT-SETUP-PROMPT.md](AGENT-SETUP-PROMPT.md)**.

Works for any app that opens in a browser: React, Next.js, Vue, ASP.NET / Blazor,
Django, Laravel… The examples use an ASP.NET app called `AlgoSharp` at
`http://localhost:5295`. Replace the paths and URL with your own.

---

## 1. Layout

The video project lives in a `video\` subfolder of your app:

```
MyApp\                  ← your app (its own git repo)
├── src\ ...            ← your code, untouched
├── .gitignore          ← add "video/" here
└── video\              ← Remotion project created by setup.ps1
    ├── brand.md
    ├── prompts\01 … 07
    ├── .claude\skills\  ← skills for Claude Code (project only)
    ├── .agents\skills\  ← skills for Codex (if you install them)
    ├── public\audio\ public\screens\ public\brand\
    └── out\             ← rendered MP4s
```

Why a subfolder:

- Remotion's `package.json` / `node_modules` never mix with your app's dependencies.
- Delete `video\` and your app is exactly as before.
- The agent can still read `..\src` to learn your real page names and routes.

---

## 2. Setup (manual, once per app)

Open **your own PowerShell window** (Start menu → "Terminal"/"PowerShell", or the
VS Code terminal). Doing it yourself means arrow keys and typing always reach the
installers.

### 2.1 Keep the video folder out of your app's git

```powershell
cd "E:\Path\To\MyApp"
Add-Content .gitignore "`n# Demo video project`nvideo/"
```

### 2.2 Run setup into `MyApp\video`

```powershell
powershell -ExecutionPolicy Bypass -File "C:\Path\To\webapp-video-pipeline\scripts\setup.ps1" -ProjectPath "E:\Path\To\MyApp\video"
```

Answer the questions:

| Question | Answer |
|---|---|
| Ok to proceed? (create-video) | **y** |
| Choose a template | **Blank** |
| Already inside a Git repo… continue? | **Yes** |
| Add agent skills? | Claude Code only: **Skip** (Remotion plugin has them). Using Codex: **Install all skills** |
| Open in editor? | **No** |
| You land at a new `...\video>` prompt (cmd) | type **`exit`** — setup is paused under it. **Don't close the window**, or setup stops before copying `brand.md`, prompts and skills. |
| `video-storyboarding` (y/N) | **y** — copied from the kit's bundled `skills\` folder, no picker. |
| `tts-script-writer`, `iopho-voiceover-tts` (y/N) | **y** → agent **Claude Code** (and/or **Codex**) → scope **Project** → install method **Copy** → **Yes** |

Then check:

```powershell
Get-ChildItem "E:\Path\To\MyApp\video\.claude\skills"
```

You should see `video-storyboarding`, `tts-script-writer`, `iopho-voiceover-tts`.

> **Stuck in a picker?** Press **Esc**, `q` or **Ctrl+C**. Setup moves on (or stops);
> run it again — finished steps are skipped.
>
> **Setup ended early?** If `brand.md` or `prompts\` are missing from `video\`, just run the
> same setup command again — it skips create-video and continues where it stopped.

**Normal messages you can ignore:**

| Message | Meaning |
|---|---|
| `[missing] ffmpeg` right after installing it | That window has the old PATH. Open a **new** terminal. |
| `6 high severity vulnerabilities` / `npm audit fix --force` | One `ws` issue counted 6 times. Safe for local use — **don't** run `--force` (it downgrades Remotion to 3.x and breaks the project). See [GUIDE: npm audit warnings](GUIDE.md#npm-audit-warnings). |
| Playwright "running install without first installing dependencies" box | Harmless — the browsers still download. |
| `SKILLS_SKILL_SKIPPED … missing frontmatter` | Other skills in that repo have broken headers; only the one you picked is installed. |
| `'Get-ChildItem' is not recognized` | You're in **cmd**, not PowerShell. Use `dir`, or type `powershell` first. |

### 2.3 Brand and voice

1. Edit `MyApp\video\brand.md` — name, colors, fonts, call to action. Put your logo in `MyApp\video\public\brand\`.
2. Audition voices and write your pick into `brand.md`:

```powershell
& "C:\Path\To\webapp-video-pipeline\scripts\audition-voices.ps1" -ProjectPath "E:\Path\To\MyApp\video"
```

---

## 3. Making a video (manual, every time)

You need **two terminal windows**.

**Terminal 1 — run your app** (however you normally do), e.g.:

```powershell
cd "E:\Path\To\MyApp"
dotnet run --project src/MyApp.Web --launch-profile http     # ASP.NET
# npm run dev                                                # Node apps
```

Wait until it prints its URL (e.g. `http://localhost:5295`) and open it once in a browser.

**Terminal 2 — run the agent inside `video\`** (Claude Code *or* Codex, below), then
paste the prompts from `video\prompts\` in order, approving each step:

| # | Prompt | Output |
|---|---|---|
| 1 | `01-storyboard.md` | `storyboard.md` |
| 2 | `02-script.md` | `script.md` |
| 3 | `03-voiceover.md` | `public\audio\` |
| 4 | `04-capture.md` | `public\screens\` |
| 5 | `05-build.md` | Remotion composition |
| 6 | `06-preview.md` | Studio preview + fixes |
| 7 | `07-render.md` | `out\*.mp4` |

Add this line to prompt 01 so the storyboard uses real page names:

```
Read ../src to understand the app's pages and routes before planning scenes.
```

**Preview (step 6) in a third window** if you like:

```powershell
cd "E:\Path\To\MyApp\video"
npx remotion studio
```

If your app already uses port 3000, Studio picks another port automatically.

---

## 4a. Run it with Claude Code

```powershell
cd "E:\Path\To\MyApp\video"
claude
```

First time in this folder:

1. `/plugin` → install **Playwright** (publisher **Microsoft**), scope **Project**. Confirm **Remotion** is listed.
2. `/mcp` → confirm the servers are connected.
3. Ask: *"List the skills you have"* — you should see the 3 project skills plus `remotion-*`.

Then paste `prompts\01-storyboard.md` (fill in the `[brackets]`) and continue to `07`.

Tips:

- Keep permission prompts **on** and read each command before approving.
- One step per message; check the output before the next prompt.
- Inside Claude Code you can hand a single step to Codex with the Codex plugin, e.g.
  *"ask Codex to fix the zoom timing in scene 3"*.

---

## 4b. Run it with Codex

Codex can follow the same prompts — they are plain text — but the Claude-specific
pieces need Codex equivalents.

| Claude Code piece | Codex equivalent |
|---|---|
| Skills in `.claude\skills\` | Install the same skills for Codex: in the installer choose agent **Codex**, or use `--agent codex`. They go to the shared `.agents\skills\` folder. |
| Remotion plugin | Answer **Install all skills** at create-video's *"Add agent skills?"* step (or add Remotion's agent skills later). |
| Playwright plugin | Add Microsoft's Playwright MCP server (`@playwright/mcp`) to Codex's MCP settings. |
| Permission prompts | Use a Codex approval mode that asks before running commands. |

Install the community skills for Codex (run inside `video\`, no `-g`):

```powershell
cd "E:\Path\To\MyApp\video"
npx -y skills add jarmen423/skills --skill tts-script-writer --agent codex
npx -y skills add iopho-team/iopho-skills --skill iopho-voiceover-tts --agent codex
```

`video-storyboarding` is bundled in the kit (`skills\video-storyboarding`); copy it to
`video\.agents\skills\video-storyboarding` for Codex.

Check where they landed:

```powershell
Get-ChildItem .agents\skills
```

Run Codex in the video folder and paste the prompts:

```powershell
cd "E:\Path\To\MyApp\video"
codex
```

If Codex doesn't pick up a skill automatically, name it in the prompt:
*"Follow the instructions in .agents/skills/tts-script-writer/SKILL.md and …"*

> Codex support for skills is newer than Claude Code's, and some skills contain
> Claude-specific lines (e.g. `allowed-tools`) that Codex ignores. Expect to adjust
> a little on the first run. Use **one agent at a time** in the same `video\` folder.

---

## 5. Common problems

| Problem | Fix |
|---|---|
| Typing doesn't reach an installer picker | Use your own terminal window (not an embedded one); click inside it first. Or press Esc / Ctrl+C and rerun setup. |
| `npm install` fails with `ENOENT` / "corrupted" | `npm cache verify`, then rerun setup. |
| `[check] … is not in …\.claude\skills` | The installer put it elsewhere (often `%USERPROFILE%\.claude\skills`). Move the folder into `video\.claude\skills\`. |
| `ffmpeg` not found right after installing | Close and reopen the terminal (and restart Claude Code / Codex). |
| `edge-tts` command not found | Fine — the skills use `python -m edge_tts`. |
| Skill says `python3` but Windows only has `python` | Tell the agent: *"use `python` instead of `python3`"*. |
| Playwright can't log in | Give it a **test account** from your app's seed/example config. Never your real account. Recording uses a private window with no saved logins, so it must log in each run. |
| Recording shows my bookmarks / extensions / real account | It used a real browser profile. Tell the agent: *"record with a fresh Playwright browser.newContext(), no profile, no storageState"* (prompt 04 already says this). |

---

## 6. Removing it from an app

```powershell
Remove-Item -Recurse "E:\Path\To\MyApp\video"
```

…and delete the `video/` line from the app's `.gitignore` if you want.
