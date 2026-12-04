---
version: alpha
name: Hermes Calm Console
description: "A restrained agent control surface: conversational content first, tool traces as quiet metadata, minimal chrome."
colors:
  primary: "#E3E3E8"
  secondary: "#A2A3AE"
  tertiary: "#AAA8FF"
  neutral: "#191A1E"
  surface: "#222328"
  surfaceSubtle: "#141518"
  borderSubtle: "#33343C"
  ink: "#191A1E"
  success: "#86C08B"
  warning: "#E0B15D"
  error: "#F87171"
typography:
  body-md:
    fontFamily: "-apple-system, BlinkMacSystemFont, Segoe UI, Inter, system-ui, sans-serif"
    fontSize: 15px
    fontWeight: 400
    lineHeight: 1.68
  body-sm:
    fontFamily: "-apple-system, BlinkMacSystemFont, Segoe UI, Inter, system-ui, sans-serif"
    fontSize: 12px
    fontWeight: 400
    lineHeight: 1.45
  user-message:
    fontFamily: "-apple-system, BlinkMacSystemFont, Segoe UI, Inter, system-ui, sans-serif"
    fontSize: 14px
    fontWeight: 400
    lineHeight: 1.55
  mono-xs:
    fontFamily: "SF Mono, ui-monospace, monospace"
    fontSize: 11px
    fontWeight: 500
    lineHeight: 1.55
rounded:
  sm: 4px
  md: 8px
  lg: 12px
  pill: 999px
spacing:
  xs: 4px
  sm: 8px
  md: 12px
  lg: 16px
components:
  app-shell:
    backgroundColor: "{colors.neutral}"
    textColor: "{colors.primary}"
    rounded: "{rounded.sm}"
    padding: 16px
  panel:
    backgroundColor: "{colors.surface}"
    textColor: "{colors.primary}"
    rounded: "{rounded.lg}"
    padding: 16px
  border-line:
    backgroundColor: "{colors.borderSubtle}"
    textColor: "{colors.primary}"
    rounded: "{rounded.sm}"
    padding: 4px
  state-success:
    backgroundColor: "{colors.success}"
    textColor: "{colors.ink}"
    rounded: "{rounded.sm}"
    padding: 4px
  state-warning:
    backgroundColor: "{colors.warning}"
    textColor: "{colors.ink}"
    rounded: "{rounded.sm}"
    padding: 4px
  state-error:
    backgroundColor: "{colors.error}"
    textColor: "{colors.ink}"
    rounded: "{rounded.sm}"
    padding: 4px
  tool-call-group:
    backgroundColor: "{colors.neutral}"
    textColor: "{colors.secondary}"
    rounded: "{rounded.md}"
    padding: 4px
  tool-card:
    backgroundColor: "{colors.surfaceSubtle}"
    textColor: "{colors.secondary}"
    rounded: "{rounded.md}"
    padding: 8px
  user-message:
    backgroundColor: "{colors.tertiary}"
    textColor: "{colors.ink}"
    rounded: "{rounded.lg}"
    padding: 12px
---

## Overview

Hermes WebUI should feel like a calm developer console, not a demo page assembled from colorful cards. The primary artifact is the conversation. Tool calls, thinking traces, context compaction records, token usage, and runtime status are useful, but they are transcript metadata and should sit below the visual priority of user and assistant prose.

The desired direction is Linear/Vercel precision with a little Claude-style conversational warmth: quiet surfaces, clear spacing, restrained accent use, and progressive disclosure for debugging detail.

## Colors

- **Default shell:** a neutral navigation layer (`#f1f1f3` / `#141518`) surrounds a subtly brighter content canvas (`#fafafb` / `#191a1e`). Use one fine border to separate surfaces.
- **Hierarchy:** keep icons and metadata quieter than titles. Use neutral fills for selected navigation and reserve indigo for actions, links and focus. Named skins keep their own palettes.
- **Responsive navigation:** wide screens can show rail labels; at intermediate widths use icons, then switch to the existing mobile navigation.
- **Semantic colors:** success/warning/error/info are state colors only, not decorative palette choices.

## Typography

Use the system sans stack for controls and conversational prose. Use size, weight and whitespace—not additional typefaces—to distinguish section titles from labels. Use monospace only for code, file paths, commands, tool names, and compact metadata. Avoid making whole cards feel like terminal output unless they actually are logs.

Scale should stay tight: 11px metadata, 12px labels, 14px body, 16–18px headings. Do not proliferate 10px/10.5px/12.5px one-offs unless there is a real layout constraint.

## Layout

Conversation rhythm:

1. User message — right aligned, compact bubble.
2. Assistant content — left aligned, prose-first, no heavy bubble.
3. Tool/thinking/context traces — quiet disclosure rows inside the assistant turn.
4. Raw logs/details — hidden until explicitly expanded.

Metadata should not break the reading flow. A turn that used ten tools should read as one assistant turn with one compact `Used 10 tools` disclosure, not ten content cards.

## Elevation & Depth

Use almost no shadows in the transcript. Shadows are reserved for popovers, dropdowns, modal dialogs, and floating controls. Cards inside chat should use either a subtle border or a subtle tint, not both aggressively.

## Shapes

- Rows/list items: `4–8px` radius.
- Cards/panels: `8–12px` radius.
- Pills: only true chips/badges use `999px`.
- Avoid stacks of nested rounded rectangles. If a card contains another card, one of them is probably unnecessary.

## Components

### Tool/thinking activity group

Collapsed by default in settled history and during live runs unless the user has explicitly opened that Activity row before. Persist open/closed disclosure state per chat and per turn, so switching away from a chat and coming back preserves the mode the user left it in. Summary line uses one disclosure for internals and stays intentionally terse, e.g. `Activity: 4 tools`. It should not repeat the always-present thinking area, list individual tool names, or add a second trailing count badge. Expanding reveals thinking and individual tool cards together. Thinking and tools should not create separate transcript rows unless there is an error or approval state that needs attention.

### Tool card

A tool card is a debug event row, not a chat message. Show icon, name, short target/preview, and status. Arguments and result snippets stay behind expansion. Result snippets should be truncated; full logs belong behind “show more”.

### Thinking/context cards

Same visual family as tool-call metadata. They should be quieter than assistant prose and should not use bright tinted full cards unless the user expands them.

Automatic compression follows a quiet live-only divider treatment rather than a
tool-card row. Use `Compressing context` for the active barrier and
`Context auto-compressed` after continuation/completion; render both as centered
non-interactive text with horizontal rules. Do not give it a caret, click
target, distinct accent color, special leading dot, or separate card identity.
Once the final answer is settled, omit the live-only compression row unless it is
needed to explain a visible recovery or error state.

### Composer

The default chat uses 14 px Inter for user messages and assistant prose. User messages have evenly rounded corners. Inline links use weight and an underline; completed replies expose timing and available tool details in an expandable outcome line. Background process wakeups appear as transcript markers: select one to inspect its command and output, or open the background status in the title bar for the latest event.

The default composer folds to one line when idle. Focus or a draft reveals settings. The plus button opens the tools menu on the first click, including when folded. Named skins retain their existing controls. Verify the folded first click and Ledger selection with `bash tests/browser_unfolding_ledger.sh` against an isolated local WebUI on port 18816.

## Do's and Don'ts

Do:

- Collapse noisy agent internals by default.
- Use one accent color at a time.
- Prefer neutral borders and restrained surfaces.
- Make debug traces accessible and inspectable without making them visually dominant.
- Add stable class/data hooks for future visual regression tests.

Don't:

- Render every tool call as a first-class chat card.
- Mix gold, cyan, purple, orange, red, and green as decorative colors in the same viewport.
- Add new hardcoded radius/color values when a token exists.
- Use shadows, gradients, and hover transforms for routine controls.
- Hide important error or approval states; those are allowed to be prominent because they require action.
