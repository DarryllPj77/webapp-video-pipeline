---
name: video-storyboarding
description: Plan a product or tech demo video before building it. Produces storyboard.md (and storyboard.json for Remotion) with a story arc, scene-by-scene narration, visuals, on-screen text and frame-accurate timing, then checks pacing and hands off to Remotion. Use when asked to plan, storyboard or script a demo/explainer/launch video, or before building any video with Remotion.
---

# Video storyboarding

Plan the story first; build it second. This skill ends with a reviewed storyboard, not a rendered video.
When the user approves the storyboard, build it with Remotion (see "Handoff to Remotion").

## 1. Gather the facts (before writing anything)

- **Goal and audience**: what should a viewer think, feel or do afterwards? Who are they (developers, recruiters, investors, students)?
- **Length and format**: duration (default 60 s), aspect ratio (16:9 landscape, 9:16 vertical, 1:1 square), fps (default 30).
- **Product truth**: read the codebase, README and any requirements. List only features that actually exist and can be shown.
  Never invent features, numbers, benchmarks, customers or testimonials. Mark anything unverified as `TODO: confirm`.
- **Assets**: logos, screenshots, screen recordings, brand colours, fonts, music. Note what is missing.
- If the goal, audience or length is unknown and matters, ask once; otherwise state your assumption at the top of the storyboard.

## 2. Choose the arc

Default for demos (AIDA), proportions of total length:

| Beat | Share | Purpose |
|---|---|---|
| Hook (Attention) | ~10% | The problem or a striking result in the first 3 seconds. No logo intro first. |
| Problem / Interest | ~20% | Why it matters to this audience; one concrete pain. |
| Demo / Desire | ~50% | The product doing the job: 2-4 key moments, each showing one capability. |
| Proof + CTA (Action) | ~20% | One verified result, then one clear next step (URL, repo, "try it"). |

Other arcs when they fit better: problem → solution → result (short ads), before/after (transformations),
step-by-step tutorial (how-to), feature tour (changelogs). State which arc you chose and why.

## 3. Write the scenes

For each scene record:

- **ID and beat** (e.g. `S3 · Demo`)
- **Time**: start-end in seconds **and** frames at the chosen fps (e.g. `12.0-20.0 s · 360-600 f`)
- **Narration / voiceover**: at most ~2.5 words per second of scene (60 s ≈ 140-150 words total)
- **On-screen text**: short (≤ 7 words per line, ≤ 2 lines); never just repeat the narration
- **Visual**: what is on screen, camera/motion (zoom, pan, highlight), key element in focus
- **Transition** into the next scene (cut, fade, slide, match-cut)
- **Assets needed** and their status (have / need / placeholder)

One idea per scene. Typical scene length 3-8 s; nothing under 1.5 s unless it is a deliberate rapid montage.

## 4. Check pacing and flow (fix before handing off)

- Scene durations sum exactly to the target length (frames add up too).
- The hook lands within 3 s; the product is visible by ~25% of the runtime.
- Narration word count fits each scene (≤ 2.5 words/s); leave ~0.5 s breathing room at scene ends.
- Each scene answers "why should the viewer keep watching?"; cut scenes that don't move the story.
- Every claim is something the product really does (from step 1); proof uses real numbers only.
- On-screen text is readable: on screen ≥ ~1 s per 3 words, large enough at the target resolution.
- The CTA is single and specific.

Report the checks as a short pass/fix list at the end of the storyboard.

## 5. Output

Write **storyboard.md** (human review) with: title, goal, audience, length/aspect/fps, chosen arc, assumptions,
a scene table, full narration script, asset list, and the pacing checklist.

Also write **storyboard.json** (machine handoff) when the next step is Remotion:

```json
{
  "title": "FourCUDA demo",
  "fps": 30, "width": 1920, "height": 1080,
  "durationInFrames": 1800,
  "scenes": [
    {
      "id": "S1", "beat": "hook",
      "from": 0, "durationInFrames": 90,
      "narration": "…",
      "onScreenText": ["…"],
      "visual": "…",
      "transitionIn": "cut",
      "component": "HookScene",
      "assets": [{ "file": "logo.svg", "status": "have" }]
    }
  ]
}
```

`from` of each scene = sum of previous `durationInFrames`; the last scene ends at `durationInFrames`.

Then stop and ask the user to review. Do not start building until they approve or edit it.

## Handoff to Remotion (after approval)

- One `<Composition>` using `fps`, `width`, `height`, `durationInFrames` from storyboard.json.
- One component per scene, placed with `<Series>` (or `<Sequence from={…} durationInFrames={…}>`), props from the JSON.
- Animate with `useCurrentFrame()` + `interpolate()` / `spring()`; keep timings in frames, derived from the storyboard.
- Put assets in `public/` and load them with `staticFile()`; use placeholders for assets marked `need`.
- Narration audio (if any) as `<Audio>` per scene so it stays aligned when scenes change length.
- Preview with `npx remotion studio`; render with `npx remotion render`. Install Remotion only with the user's approval.
- If the storyboard changes, update storyboard.json first and regenerate timings from it.
