# Brand

> Claude reads this file for every video. Keep it short and specific.

## Identity

- **Product name:** [Your App]
- **Tagline:** [One line]
- **Website / URL shown at the end:** [https://example.com]

## Colors (hex)

- **Primary:** #4F46E5
- **Secondary:** #06B6D4
- **Background:** #0F172A
- **Text:** #F8FAFC
- **Accent / highlight (callouts, zoom borders):** #F59E0B

## Typography

- **Headings:** Inter, 700
- **Body / captions:** Inter, 500
- (Load from `@remotion/google-fonts` so renders are consistent.)

## Logo

- **Path:** `public/brand/logo.svg`
- **Light-background version:** `public/brand/logo-dark.svg`

## Intro (2–3 s)

- Logo fades/scales in on background color, product name + tagline below.

## Outro (3–4 s)

- Logo, call to action ("Try it free at …"), URL.

## Captions

- Position: bottom center, max 2 lines, ~42 characters per line
- Style: white text, 60% black rounded box behind it
- Highlight the currently spoken word in the accent color

## Motion style

- Transitions: quick fade or slide (10–15 frames)
- Zooms: smooth ease-in-out to 1.4–1.8× on the element being discussed
- Cursor: visible, with a soft click ripple
- Pace: calm, no flashy effects

## Voice (fill in after auditioning)

- **voice:** en-US-JennyNeural
- **rate:** +0%
- **pitch:** +0Hz
- **Tone:** friendly, clear, not salesy

## Video defaults

- **Resolution:** 1920x1080, 30 fps
- **Vertical version:** 1080x1920 when requested
- **Output folder:** `out/`
