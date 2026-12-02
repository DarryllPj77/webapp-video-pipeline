# Let Your AI Agent Set It Up

Short copy-paste prompts for **Claude Code** or **Codex**. Open the agent **in your app's
folder** and paste one. They're written to be direct and output-focused to save tokens.

| Prompt | Use it to |
|---|---|
| **A** | First time: clone the kit and set up `./video` |
| **B** | Another app (kit already cloned) |
| **C** | Plan only — get manual steps, no changes |
| **D** | Fill `brand.md` + prompts for your app |
| **E** | Quick "am I ready?" check |

Installer pickers (arrow keys) may need you: the agent will hand you the command.

---

## A — first time

````text
Set up the webapp-video-pipeline kit for this app. Ask before installs. Be brief.
1. Clone https://github.com/DarryllPj77/webapp-video-pipeline.git outside this project (ask where; git pull if present).
2. Add `video/` to this app's .gitignore. Don't touch app code.
3. Run: powershell -ExecutionPolicy Bypass -File "<kit>/scripts/setup.ps1" -ProjectPath "<this app>/video"
   If it needs interactive answers, give me the command + answers (Blank, Yes, Skip, No, exit) and wait.
4. Skills go project-only (no -g). Use --agent claude-code or --agent codex for what you are.
5. Then do Prompt D from <kit>/docs/AGENT-SETUP-PROMPT.md.
Reply with: done / what I must do next.
````

## B — another app

````text
Kit is at <PATH TO webapp-video-pipeline>. git pull it, then do Prompt A steps 2–5 for this app. Be brief.
````

## C — plan only

````text
Don't change files. Using https://github.com/DarryllPj77/webapp-video-pipeline (README + docs/USE-WITH-YOUR-APP.md)
and this app, give me the exact PowerShell steps to set it up in ./video, start this app (URL),
and prompts 01–07 filled for its real flows. Numbered list only.
````

## D — fill brand.md and prompts

````text
./video has the video pipeline. Fill it in for this app. Don't change app code or install anything.
- brand.md: real name, tagline, CTA/URL, hex colors + fonts from the app's CSS/theme, logo → video/public/brand/ if one exists.
- Copy video/prompts/01–07 to video/prompts/filled/ with every [bracket] filled: local URL, demo, 60s,
  audience, 4–6 real flows by page name, test-account file (name only), composition <App>Demo.
  Add "Read ../<front-end src> for page names" to 01. Keep 04's private-browser line.
- video/VIDEO-SETUP.md: exact commands to start the app, open the agent in ./video, run filled/01–07.
Reply: brand values chosen, flows picked, first command to run.
````

## E — quick ready check

````text
Read-only quick check of ./video. No fixes, no long output. One line each, ✅/❌ + fix command if ❌:
node, python -m edge_tts, ffmpeg, Playwright Chromium, video/node_modules, 3 skills in
video/.claude/skills (or .agents/skills), brand.md has no placeholders, prompts/filled exists,
video/ in .gitignore, app URL responds (don't start it). Ignore the known @remotion ws npm audit warning.
End with READY or NOT READY.
````

---

## Notes

- Keep permission prompts **on**. Test accounts only.
- Recording uses a **private browser window** (fresh Playwright context, no profile or saved logins).
- Skills are third-party: skim what the agent says each one does before approving.
