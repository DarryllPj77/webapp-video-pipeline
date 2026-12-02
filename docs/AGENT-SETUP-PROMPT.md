# Let Your AI Agent Set It Up

Copy-paste prompts for **Claude Code** or **Codex** that:

1. clone this kit,
2. set up the video pipeline inside **your existing app**,
3. verify everything, and
4. write you a **personal manual guide for that project** (`video/VIDEO-SETUP.md`) so you
   can do it by hand next time.

## How to use

1. Open a terminal **in your app's folder** (the project you want a video of).
2. Start your agent there: `claude` or `codex`.
3. Paste **Prompt A** below. Approve each step it asks about.
4. For more apps later, paste **Prompt B** (the kit is already cloned).
5. After setup, paste **Prompt D** to fill in `brand.md` and all 7 prompts for your app.
6. Paste **Prompt E** any time to verify everything is ready (READY / NOT READY checklist).

> The agent will stop and hand you a few interactive installer steps (arrow-key pickers).
> That's expected — those installers don't work well when an agent drives them.

---

## Prompt A — first time (clone + set up + personal guide)

````text
I want to make narrated demo videos of THIS project using the webapp-video-pipeline kit.
Work step by step, tell me what you're about to do, and ask before installing anything.

## 1. Get the kit
- Clone https://github.com/DarryllPj77/webapp-video-pipeline.git into a folder OUTSIDE
  this project (ask me where; suggest a sibling folder or my home folder).
  If it's already cloned there, `git pull` instead.
- Read its README.md, docs/USE-WITH-YOUR-APP.md and docs/GUIDE.md before continuing.

## 2. Understand this project
- Figure out what kind of web app this is, how to start it locally, and the local URL
  (look at README, RUN-LOCAL / CONTRIBUTING docs, package.json scripts, launchSettings.json,
  docker-compose, .env.example, etc.).
- Find where test/seed accounts are defined (seed files, fixtures, .env.example).
  Do NOT print secret values in chat — just tell me the file names.
- Summarize: app type, start command(s), dependencies to start first (DB, Docker...),
  URL, test-account source, main pages/flows worth showing in a video.

## 3. Prepare this project
- Add `video/` to this project's .gitignore (with a comment). Don't change anything else
  in my app's code.

## 4. Run the setup
- Check prerequisites: node, npm, python, ffmpeg. If something is missing, tell me the
  winget command and wait for me.
- Create the Remotion project in ./video using the kit's script:
  `powershell -ExecutionPolicy Bypass -File "<kit>/scripts/setup.ps1" -ProjectPath "<this project>/video" -SkipSkills`
  If the create-video step needs interactive answers you can't give, STOP and give me the
  exact command to run myself in my own terminal, plus the answers from
  docs/USE-WITH-YOUR-APP.md (Blank / Yes / Skip or Install-all agent skills / No / type exit).
- Install the community skills **project-only** (never global, never `-g`) into ./video.
  Before each one, show me its GitHub repo and summarize what its SKILL.md does and any
  scripts it runs, then ask for my OK:
  - video-storyboarding (bundled in the kit at skills/video-storyboarding — just copy that
    folder; it was removed from yonatangross/orchestkit)
  - tts-script-writer (jarmen423/skills)
  - iopho-voiceover-tts (iopho-team/iopho-skills)
  Use `--agent claude-code` if you are Claude Code, `--agent codex` if you are Codex.
  If an installer opens an arrow-key picker you can't drive, give me the command to run
  myself and the exact keys to press. Never select all skills in a picker.

## 5. Verify
- node_modules exists in ./video and `npx tsc --noEmit` passes there.
- Skills are in ./video/.claude/skills (Claude Code) or ./video/.agents/skills (Codex).
- `python -m edge_tts --version` and `ffmpeg -version` work.
- Playwright Chromium is installed.
- Report anything that failed and how to fix it.

## 6. Write my personal manual guide
Create ./video/VIDEO-SETUP.md written for THIS project, with exact copy-paste commands
(PowerShell, full paths, no placeholders):
1. What was installed and where (kit path, video path, skills list).
2. How to start this app for recording (every command in order, the URL, which test
   account file to use — file name only).
3. How to open my agent in ./video (Claude Code: `claude`, then /plugin for Microsoft
   Playwright with Project scope; Codex: `codex`, plus the Playwright MCP note).
4. The 7 video prompts (video/prompts/01–07) with the [brackets] already filled in for
   this project where you can: URL, a suggested length, audience, and 3–5 real flows/pages
   you found in step 2. Add "Read ../src to understand the pages" to prompt 01.
5. brand.md: what to fill in, with suggestions from this project (name, colors from its
   CSS/theme if you can find them, logo file if one exists).
6. How to audition voices (the kit's audition-voices.ps1 with -ProjectPath).
7. How to re-run setup manually if something breaks, and how to remove ./video completely.
8. Troubleshooting specific to what happened during this setup.

Finish with a short summary of what's done, what I still need to do, and the path to
VIDEO-SETUP.md.

Rules: test accounts only, never real credentials; don't commit or push anything in my
app; keep everything video-related inside ./video; ask before any install or deletion.
````

---

## Prompt B — another project (kit already cloned)

````text
Set up the webapp-video-pipeline for THIS project. The kit is already cloned at:
<PATH TO webapp-video-pipeline>

`git pull` the kit first, read its docs/AGENT-SETUP-PROMPT.md and follow
"Prompt A" from step 2 onward for this project (understand the app, add video/ to
.gitignore, run setup into ./video, install the 3 skills project-only after showing me
each one, verify, and write ./video/VIDEO-SETUP.md with exact commands for this project).
Ask before installing anything.
````

---

## Prompt C — "just give me the manual steps" (no changes)

Use this if you want the agent to **only plan**, and you'll do everything yourself.

````text
Don't change any files. Read https://github.com/DarryllPj77/webapp-video-pipeline
(README.md and docs/USE-WITH-YOUR-APP.md) and inspect THIS project.
Then write out, in chat, a manual step-by-step guide for setting the pipeline up in this
project: exact PowerShell commands with real paths, how to start this app and its URL,
the setup answers, how to open Claude Code or Codex in ./video, and the 7 video prompts
with the [brackets] filled in for this project's real pages and flows.
````

---

## Prompt D — fill in brand.md and the prompts (after setup)

Use this when `./video` is already set up and you want the agent to prepare everything
for your first video: real brand values from your app, all 7 prompts filled in, and a
personal guide. Open your agent **in your app's folder** and paste it.
Change the lines marked `← adjust` if the defaults don't fit.

````text
This project has a video pipeline set up in ./video (Remotion + skills, from the
webapp-video-pipeline kit). Prepare it so I can make a demo video. Don't record,
render or install anything yet, and don't change my app's code.

## 1. Understand the app
- Read the README, any run/contributing docs, and the web front-end source (pages, routes,
  components, CSS/theme files, launch/config files such as package.json scripts,
  launchSettings.json, docker-compose, .env.example).
- Work out: what the app does, who it's for, the start commands (including anything that
  must start first, like a database or Docker), the local URL, the main pages and the
  4–6 most impressive user flows.
- Find where test/seed accounts are defined. Give me file names only, never secret values.

## 2. Fill in ./video/brand.md
- Product name, a short tagline, and the final call to action/URL (use the live site URL
  if the repo has one, e.g. in README or deploy config).
- Colors: take the real primary/secondary/background/text/accent hex values from the app's
  CSS or theme. If it has no clear theme, propose a palette that fits and say so.
- Fonts: use the app's fonts if defined, otherwise Inter.
- Logo: if the repo has a logo/favicon (svg/png), copy it to ./video/public/brand/ and set
  the path. If not, say "text-only intro".
- Keep the voice section as en-US-JennyNeural +0% unless I tell you otherwise.
- Keep the file's structure; replace every placeholder.

## 3. Fill in the prompts
For each of ./video/prompts/01-storyboard.md … 07-render.md, create a filled copy in
./video/prompts/filled/ with every [bracket] replaced for this app:
- URL: the local URL from step 1.
- Type: demo.                                   ← adjust (tutorial / demo / promo)
- Length: 60 seconds.                           ← adjust
- Audience: <describe who uses this app>.       ← adjust, or let the agent infer it
- Flows: the real flows from step 1, in a sensible order, using real page names.
- Test account: point to the file from step 1 (no values).
- Keep 04-capture's private-browser rules (fresh Playwright context, no profile, no saved
  storageState) exactly as written.
- Composition name: <AppName>Demo; output file: out/<app-name>-demo-v1.mp4.
- Add to 01: "Read the app's front-end source in ../ to understand the pages before
  planning scenes." (use the real relative path you found).
Don't edit the original prompts.

## 4. Write ./video/VIDEO-SETUP.md
A personal guide with exact PowerShell commands (full paths, no placeholders):
1. How to start this app for recording (every dependency and command in order, and the
   "listening on" URL to wait for).
2. How to open the agent in ./video — Claude Code: `claude`, then /plugin → Playwright
   (publisher Microsoft, Project scope); Codex: `codex` with the Playwright MCP server.
3. How to audition voices with the kit's scripts/audition-voices.ps1 -ProjectPath "<full
   path to ./video>" (find the kit path, or ask me).
4. The order to run prompts/filled/01 … 07 and what to check after each.
5. How to preview (npx remotion studio) and render.
6. Known notes: npm audit `ws` warnings are safe (don't use --force); open a new terminal
   if ffmpeg isn't found; test accounts only.

## 5. Report back
Short summary: the brand values you chose and where they came from, the flows you picked,
anything you couldn't find, and the first command I should run next.
Ask before doing anything outside ./video.
````

**You get:**

- `video/brand.md` — filled with your app's real name, colors, fonts and logo.
- `video/prompts/filled/01–07` — ready to paste in order (originals stay as templates).
- `video/VIDEO-SETUP.md` — your step-by-step guide for this app.

Then open your agent in `./video` and paste `prompts/filled/01-storyboard.md`.

---

## Prompt E — verify my setup is done

Use this any time — right after setup, after Prompt D, or before making a video — to
get a clear **READY / NOT READY** checklist. It only checks; it changes nothing.
Open your agent **in your app's folder** and paste it.

````text
Verify that the webapp-video-pipeline setup in ./video is complete and ready for making
a video. ONLY check and report — don't install, fix, delete or change any files. Use
read-only commands. Never print secret values.

Check each item and mark it ✅ pass, ⚠️ warning, or ❌ fail, with the evidence
(command output or file path) and, for anything not ✅, the exact fix command:

## Tools (on PATH in a fresh shell)
1. node (18+), npm, npx — show versions.
2. python, and `python -m edge_tts --version` works.
3. ffmpeg and ffprobe — show versions. If missing but installed, say "open a new terminal".
4. Playwright Chromium is downloaded (%LOCALAPPDATA%\ms-playwright\chromium-*).

## Video project (./video)
5. package.json exists and node_modules is installed (`npm ls --depth=0` has no missing deps).
6. `npx tsc --noEmit` passes in ./video.
7. `npx remotion versions` shows matching Remotion versions.
8. `npm audit`: if the only findings are the `ws` issue through @remotion/* packages,
   mark ⚠️ "known, safe for local use — don't run --force". Anything else: list it.
9. Folders exist: public/audio, public/screens, public/brand, audition, out, prompts.

## Skills (project-only)
10. ./video/.claude/skills (Claude Code) and/or ./video/.agents/skills (Codex) contain
    video-storyboarding, tts-script-writer, iopho-voiceover-tts, each with a SKILL.md
    that has name + description frontmatter.
11. None of these skills are installed globally (%USERPROFILE%\.claude\skills). If they
    are, mark ⚠️ and say where.
12. Remotion skills are available (Remotion plugin in Claude Code, or Remotion agent skills
    in .agents/skills for Codex).
13. Playwright: is the Microsoft Playwright plugin/MCP configured for this agent? If you
    can't tell, tell me to check with /plugin (Claude Code) or the MCP settings (Codex).

## Brand and prompts
14. ./video/brand.md has no template placeholders left ([Your App], [One line],
    example.com, default sample colors #4F46E5/#06B6D4 unless intentional).
15. Logo file referenced in brand.md exists in ./video/public/brand/ (or brand.md says
    text-only).
16. Voice + rate are set in brand.md. Note whether audition samples exist in ./video/audition.
17. ./video/prompts/01–07 exist. If ./video/prompts/filled/ exists, check no [brackets]
    remain in the filled prompts.
18. ./video/VIDEO-SETUP.md exists (optional — ⚠️ if missing, suggest Prompt D).
18b. Private browser: ./video/prompts/04-capture.md (and the filled copy, if any) tells
    Playwright to use a fresh browser.newContext() with no storageState, no user profile and
    no launchPersistentContext. ❌ if it records in a persistent/real browser profile.
    ⚠️ if any storageState/auth JSON file is saved inside ./video.

## App and git
19. This app's .gitignore ignores video/ (and `git status` shows nothing from video/).
20. Work out how to start the app and its local URL. If it's already running, check the
    URL responds (e.g. Invoke-WebRequest -UseBasicParsing, status code only). If it's not
    running, mark ⚠️ and give the start command — don't start it yourself.
21. A test-account source exists (seed/fixture/example config) — file name only.

## Report
- A table: # | check | status | evidence | fix.
- Then a verdict: **READY** (no ❌), **READY WITH WARNINGS** (only ⚠️), or **NOT READY**
  (any ❌), and the single next command I should run.
Ask me before running anything that isn't read-only.
````

**You get** a checklist table plus a verdict. Fix any ❌ with the commands it gives,
then run Prompt E again until it says **READY**.

---

## What to expect

| Step | Agent does it | You do it |
|---|---|---|
| Clone / pull the kit | ✅ | |
| Read the app, find URL and flows | ✅ | |
| Add `video/` to `.gitignore` | ✅ | |
| `create-video` questions | sometimes | if the agent hands it to you |
| Skill install pickers | sometimes | if the agent hands it to you |
| Approve each install | | ✅ |
| Verify | ✅ | |
| Write `video/VIDEO-SETUP.md` | ✅ | |
| Fill `brand.md`, pick a voice | suggestions | ✅ final choice |
| Make videos (prompts 01–07) | ✅ | approve each step |

## Safety notes

- Screen recording always uses a **private browser window** (a fresh Playwright context
  with no cookies, logins, history or extensions), so nothing from your own browser shows
  up in the video and the session is discarded afterwards.

- Keep your agent's **permission prompts on** and read every command before approving.
- The prompts tell the agent never to install skills globally, never to use real
  credentials, and never to commit or push in your app. Stop it if it tries.
- Review what the agent says each skill does before saying yes — skills are third-party code.
