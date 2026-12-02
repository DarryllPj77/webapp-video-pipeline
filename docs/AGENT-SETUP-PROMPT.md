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

- Keep your agent's **permission prompts on** and read every command before approving.
- The prompts tell the agent never to install skills globally, never to use real
  credentials, and never to commit or push in your app. Stop it if it tries.
- Review what the agent says each skill does before saying yes — skills are third-party code.
