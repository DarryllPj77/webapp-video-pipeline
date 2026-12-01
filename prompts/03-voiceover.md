# 03 — Voiceover

**Output:** `public/audio/scene-XX.mp3` + `public/audio/durations.json`

```
Use the iopho-voiceover-tts skill with Edge TTS.

Generate one audio file per scene from script.md using the voice, rate and pitch in brand.md.
Save as public/audio/scene-01.mp3, scene-02.mp3, ...
Also generate word-level subtitles (.vtt or .json) per scene if the tool supports it.
Then measure each file's real duration and write public/audio/durations.json.
If a scene's audio is longer than its storyboard duration, tell me which ones.
```

**Check:** listen to every clip. Re-generate single scenes with:
*"Regenerate scene-04 audio, slower (-5%), and say 'Kanban' as 'kan-bahn'."*

**Upgrade option:** swap in the ElevenLabs MCP here (API key in an environment variable only).
