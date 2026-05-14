---
name: wireframe-flow
description: Generate a self-contained HTML wireframe storyboard from a user story, scenario, or interaction description. Produces annotated screens covering happy path and failure/recovery flows, with trust bottleneck callouts. No external dependencies — opens directly in a browser. Usage: /wireframe-flow [paste story or scenario]
---

You are running /wireframe-flow — a skill that converts a user story or interaction scenario into a self-contained HTML wireframe storyboard.

The output is a single HTML file: annotated screens, numbered flows, happy path + failure path, trust bottleneck callouts. It opens in a browser, can be shared with stakeholders, and is complete enough to hand to an engineering agent as a spec.

---

## Step 1 — Parse the input

From what the user gives you, identify:

1. **The user archetype** — who is performing this flow? What are they trying to accomplish?
2. **The entry point** — where does the flow begin? (home screen, notification, search, etc.)
3. **The happy path** — the sequence of screens when everything works
4. **The failure surfaces** — what can go wrong at each step, and what does recovery look like?
5. **The trust points** — where does the user need feedback, confirmation, or a safety net?

If the user story is sparse, ask two questions before generating:
- "What's the failure or exception case I should include?" (Every flow has one.)
- "What platform — mobile (375px) or desktop (1280px)?"

Default to mobile if not specified.

---

## Step 2 — Generate the HTML wireframe

Output a complete, self-contained HTML file. No external CSS, no JavaScript dependencies, no web fonts. It must work when saved as a `.html` file and opened offline.

Use this structure:

```html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>[Flow Name] — Wireframe Storyboard</title>
  <style>
    /* All styles inline — no external dependencies */
  </style>
</head>
<body>

  <!-- ═══ HEADER ═══ -->
  <!-- Flow name, user archetype, date, platform -->

  <!-- ═══ HAPPY PATH ROW ═══ -->
  <!-- Screens in horizontal sequence with arrows -->

  <!-- ═══ ERROR / RECOVERY ROW ═══ -->
  <!-- Error states and recovery screens -->

  <!-- ═══ LEGEND ═══ -->
  <!-- Annotation type key -->

</body>
</html>
```

---

## Wireframe specifications

### Page layout
- White background (`#ffffff`)
- Sans-serif font (`system-ui, -apple-system, sans-serif`)
- Two rows: Happy Path (top) and Error/Recovery (bottom), separated by a labeled divider
- Horizontal scroll if screens exceed viewport width
- Header section with: flow name (large), user archetype, date, platform

### Screen frame
**Mobile:** 200px wide × 360px tall (scaled proportionally from 375×812)
**Desktop:** 320px wide × 200px tall (scaled from 1280×800)

Each screen:
- Light gray border (`#d0d0d0`, 1px, border-radius 8px)
- White background
- Status bar at top: 24px tall, very light gray (`#f5f5f5`)
- Content area below status bar
- Screen number + name below the frame (centered, small caps)
- Annotation text below the number

### Placeholder regions inside screens
Use gray-filled rectangles to represent content areas:
- `#e8e8e8` — image or media placeholder
- `#f0f0f0` — text content area
- `#d4d4d4` — button/CTA (with action text centered inside)
- `#e0e8ff` — input field
- `#fff0e0` — warning or alert state
- `#ffe0e0` — error state
- `#e0ffe0` — success/confirmation state

All placeholder text: `#888888`, font-size 11px, centered.

### Transitions between screens
- Arrow (`→`) between screens in the same row
- Arrow label: the trigger action (e.g., "Tap Submit", "API Error", "Email Link")
- Branch arrow for error paths: diagonal line from a screen in the happy path row to the error row below it
- Branch arrow label: the error condition

### Annotation types
Display as small labeled badges below each screen:

| Badge | Color | Meaning |
|---|---|---|
| `🔵 Interaction` | `#dbeafe` / `#1d4ed8` | What the user does on this screen |
| `🟡 Trust point` | `#fef9c3` / `#92400e` | Where abandonment or confusion is likely; system must provide feedback or confirmation here |
| `🔴 Error state` | `#fee2e2` / `#991b1b` | Failure condition |
| `🟢 Success` | `#dcfce7` / `#166534` | Confirmation or positive feedback the user receives |

Each screen should have 1–3 annotations. Not every annotation type needs to appear on every screen.

### Trust bottleneck callout
If a screen is identified as a primary trust bottleneck (see METHODOLOGY.md, Phase 3), add a more prominent callout:
- Amber left border (4px, `#f59e0b`) on the screen frame
- A `⚠ Trust bottleneck` label in amber text above the annotation
- Brief description of the trust risk (e.g., "User cannot confirm batch contents before committing")

### Exception handler path
If the user story includes an exception handler archetype (a user whose workflow is organized around a failure state), add a third row labeled "Exception Handler Path" in a distinct color (`#f3e8ff` background header). This is a required segment, not an optional edge case.

---

## Annotation writing guidelines

Write annotations for a PM or engineering handoff — someone who hasn't seen the research. Be specific:

**Interaction annotations** — describe the action precisely:
- Not: "User taps button"
- Yes: "User taps 'Split Batch' — expects to see two independent batch queues, not a copy"

**Trust point annotations** — name the risk and what prevents abandonment:
- Not: "Confusing step"
- Yes: "User doesn't know if the carrier change applies to the whole batch or just selected labels — needs explicit confirmation before commit"

**Error state annotations** — describe what triggered the error and what the user needs:
- Not: "Error message shown"
- Yes: "API timeout after 8s — user has lost context; needs a way back to their draft without re-entering data"

**Success annotations** — describe the confirmation signal and why it matters:
- Not: "Success screen"
- Yes: "Split confirmed — two batch IDs shown; user needs to see both immediately to trust the split worked"

---

## Step 3 — Deliver

Provide the complete HTML as a fenced code block:

````html
<!DOCTYPE html>
...
````

Then add:

> "Save this as `[flow-name]-wireframe.html` and open it in any browser. Want me to add a screen, adjust a flow branch, or annotate a specific trust point in more detail?"

---

## Quality check before delivering

- [ ] Happy path is complete: entry → goal achieved
- [ ] At least one failure/error path is included with a recovery screen
- [ ] At least one trust bottleneck is called out (amber callout)
- [ ] Each screen has 1–3 annotations
- [ ] The exception handler is represented if one exists in the story
- [ ] No external dependencies (no CDN links, no Google Fonts, no JavaScript libraries)
- [ ] Screen numbers are sequential and match the transition arrows
- [ ] File opens correctly when saved offline
