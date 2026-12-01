# The Plan

Free tools wherever possible.

## Your stack

| Stage | Tool | Cost |
|---|---|---|
| Story and flow | video-storyboarding skill | Free |
| Narration script | tts-script-writer skill | Free |
| Voice choice and voiceover | iopho-voiceover-tts with Edge TTS | Free |
| Capture the app | Playwright plugin | Free |
| Zooms, callouts, transitions | walkthrough-video skill | Free |
| Build and render | Remotion plugin ✅ | Free |
| Captions | remotion-captions ✅ | Free |
| Post-processing | FFmpeg | Free |
| *Optional upgrade* | ElevenLabs MCP (better voices) | Free tier |

## Phase 1: Setup (once, about 30 min)

1. Install **Node.js, Python and FFmpeg**.
2. Create the project (`scripts/setup.ps1` does this for you):
   ```bash
   npx create-video@latest app-videos
   cd app-videos
   npm install
   pip install edge-tts
   ```
3. **Review each community skill's SKILL.md on GitHub**, then install them **into the project** (run from inside `app-videos`, no `-g`):
   ```bash
   npx playbooks add skill yonatangross/orchestkit --skill video-storyboarding
   npx -y skills add jarmen423/skills --skill tts-script-writer --agent claude-code
   npx -y skills add iopho-team/iopho-skills --skill iopho-voiceover-tts --agent claude-code
   npx -y skills add jezweb/claude-skills --skill walkthrough-video --agent claude-code
   ```
4. Add the **Playwright** plugin (Microsoft source only, **Project** scope). Remotion is already added.
5. Run `claude`, then check `/mcp` and `/plugin`.

## Phase 2: Brand and voice setup (once)

6. **Create brand.md** (start from `templates/brand.md`) with your colors, fonts, logo path, and intro and outro style.
7. **Audition voices** (`scripts/audition-voices.ps1`, or ask Claude):
   > Make 10-second samples of this line with 5 Edge TTS voices: GuyNeural, JennyNeural, AriaNeural, SoniaNeural, fil-PH-AngeloNeural. Save them to audition/.
8. Pick one and **save it in brand.md**, including the voice and the rate.

## Phase 3: Make each video (about 1–2 hours)

Run the web app first, then go through these steps in Claude Code, approving each one:

| Step | Prompt summary | Output |
|---|---|---|
| 1 | Storyboard the flows for [URL], [length], [audience] | storyboard.md |
| 2 | Write the narration per scene | script.md |
| 3 | Generate the voiceover with the voice from brand.md | public/audio/ |
| 4 | Playwright: record each scene at 1920x1080 | public/screens/ |
| 5 | Build with walkthrough-video and Remotion: sync to audio, zooms, captions, transitions, brand.md style | Composition |
| 6 | `npx remotion studio`, then fix anything | Preview |
| 7 | Render 16:9 (plus 9:16 if needed) | out/*.mp4 |

Ready-to-paste prompts for every step are in [`../prompts/`](../prompts/).

## Phase 4: Automate (after 1–2 successful videos)

9. Combine Phase 3 into **one custom skill**, so any web app needs one prompt:
   > Make a [tutorial/demo/promo] video for [URL] covering [flows].

## Safety rules

- Keep the separate `app-videos` folder free of personal files and keys.
- Use test accounts only when Playwright browses.
- Keep permission prompts **on**.
