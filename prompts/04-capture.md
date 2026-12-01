# 04 — Capture the app (Playwright)

**Output:** `public/screens/scene-XX.webm` (or `.png`) + `public/screens/targets.json`

> ⚠️ Make sure the app is running and you're using a **test account** with fake data.

```
Use Playwright. The app is running at [http://localhost:3000].
Test account: read it from [.env.test / the project's seed file] — don't print it in chat.

For each scene in storyboard.json:
- Viewport 1920x1080, device scale factor 1, light/dark mode: [light].
- Perform the scene's UI action slowly and naturally (type with a small delay, pause ~500 ms after clicks).
- Record a video clip to public/screens/scene-XX.webm (or a screenshot .png if the scene is static).
- Save the bounding box of the zoom target element for each scene into public/screens/targets.json.

Hide anything personal (emails, avatars) if it shows up. Don't submit anything outside the app.
Show me a list of captured files when done.
```

**Check:** open a few clips. Wrong page state? Re-capture just that scene.
