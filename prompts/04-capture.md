# 04 — Capture the app (Playwright, private browser)

**Output:** `public/screens/scene-XX.webm` (or `.png`) + `public/screens/targets.json`

> ⚠️ Make sure the app is running and you're using a **test account** with fake data.

Recording always happens in a **private (incognito-style) browser window**: a fresh
Playwright browser context with no saved cookies, logins, history, extensions or
autofill. Nothing from your own browser can appear in the video, and nothing from
the recording is saved afterwards.

```
Use Playwright. The app is running at [http://localhost:3000].
Test account: read it from [.env.test / the project's seed file] — don't print it in chat.

Record in a PRIVATE browser window:
- Launch Playwright's bundled Chromium (not my installed Chrome/Edge, no user profile,
  no launchPersistentContext, no extensions).
- Create a fresh browser.newContext() with no storageState, so there are no cookies,
  logins, history or autofill from anywhere else. Use a new context per recording run.
- Log in with the test account inside that context only. Don't save storageState to disk.
- When finished, close the context and browser so the session is discarded.

For each scene in storyboard.json:
- Viewport 1920x1080, device scale factor 1, light/dark mode: [light].
- Perform the scene's UI action slowly and naturally (type with a small delay, pause ~500 ms after clicks).
- Record a video clip to public/screens/scene-XX.webm (or a screenshot .png if the scene is static).
- Save the bounding box of the zoom target element for each scene into public/screens/targets.json.

Hide anything personal (emails, avatars) if it shows up. Don't submit anything outside the app.
Show me a list of captured files when done, and confirm the recording used a fresh private context.
```

**Check:** open a few clips. Wrong page state? Re-capture just that scene.
No bookmarks bar, extensions, saved logins or your own account should be visible.
