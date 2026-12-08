---
name: "Hospital Easy Guide AI"
description: "Calm, accessible light-mode healthcare design system for hospital wayfinding, medication reminders, and ward bed checks across 11 languages."
---

## Overview

Hospital Easy Guide AI is a calm, trustworthy healthcare product designed for hospital visitors, elderly patients, caregivers, and ward staff. The visual language prioritizes clarity, high legibility, and zero visual noise: pure white surfaces, subtle `#F7F8FA` secondary bands, crisp `1px` `#E3E7EE` dividers, and deep navy `#0F1B2D` typography.

Color accents (`#1F6FEB` clear blue and `#6D5BD0` soft violet) are used sparingly—under 5% of any screen—for primary actions and active states. There is no dark mode, no neon glow, no gradients, no emoji, and no decorative blobs. Every interactive target meets a `44px` minimum height, and body copy starts at `16px` with `1.6` line height for effortless reading by older adults.

## Colors

Pure white (`#FFFFFF`) serves as the primary canvas, paired with very light grey (`#F7F8FA`) for secondary panels and `#E3E7EE` hairline dividers. Deep navy (`#0F1B2D`) anchors headings and primary labels, while slate (`#4A5568`) softens body text without sacrificing WCAG AA contrast. Solid red (`#D92D20`) is reserved strictly for the fixed emergency bar and 3px left-border overdue indicators.

```yaml
colors:
  primary: "#1F6FEB"
  on-primary: "#FFFFFF"
  primary-container: "#EDF0FF"
  on-primary-container: "#001944"
  secondary: "#6D5BD0"
  on-secondary: "#FFFFFF"
  secondary-container: "#F4EEFF"
  on-secondary-container: "#1A0063"
  surface: "#FFFFFF"
  on-surface: "#0F1B2D"
  on-surface-variant: "#4A5568"
  surface-secondary: "#F7F8FA"
  on-surface-secondary: "#0F1B2D"
  outline: "#E3E7EE"
  outline-strong: "#CBD5E1"
  error: "#D92D20"
  on-error: "#FFFFFF"
  error-container: "#FEF3F2"
  on-error-container: "#912018"
  success: "#067647"
  on-success: "#FFFFFF"
  success-container: "#ECFDF3"
  on-success-container: "#054F31"
  warning: "#B54708"
  on-warning: "#FFFFFF"
  warning-container: "#FFFAEB"
  on-warning-container: "#7A2E0E"
```

## Typography

**Inter** handles all Latin interface text, paired with script-specific **Noto Sans** families (Tamil, Devanagari, Telugu, Malayalam, Kannada, Bengali, Gujarati, Gurmukhi, and Arabic/Urdu) loaded in each screen's stylesheet. Headings range from `28px` to `36px` in semibold (`600`), body text is a minimum of `16px` with a `1.6` line height (`26px`), and **JetBrains Mono** renders room codes, times, and bed codes with tabular alignment.

Icons: Lucide

```yaml
typography:
  headline-lg:
    fontFamily: "Inter"
    fontSize: 36px
    fontWeight: 600
    lineHeight: 44px
    letterSpacing: -0.5px
  headline-lg-mobile:
    fontFamily: "Inter"
    fontSize: 28px
    fontWeight: 600
    lineHeight: 36px
    letterSpacing: -0.25px
  headline-md:
    fontFamily: "Inter"
    fontSize: 28px
    fontWeight: 600
    lineHeight: 36px
    letterSpacing: -0.25px
  title-lg:
    fontFamily: "Inter"
    fontSize: 20px
    fontWeight: 600
    lineHeight: 28px
    letterSpacing: 0px
  title-md:
    fontFamily: "Inter"
    fontSize: 18px
    fontWeight: 600
    lineHeight: 26px
    letterSpacing: 0px
  body-lg:
    fontFamily: "Inter"
    fontSize: 18px
    fontWeight: 400
    lineHeight: 28px
    letterSpacing: 0px
  body-md:
    fontFamily: "Inter"
    fontSize: 16px
    fontWeight: 400
    lineHeight: 26px
    letterSpacing: 0px
  label-lg:
    fontFamily: "Inter"
    fontSize: 16px
    fontWeight: 500
    lineHeight: 24px
    letterSpacing: 0px
  label-md:
    fontFamily: "Inter"
    fontSize: 14px
    fontWeight: 500
    lineHeight: 20px
    letterSpacing: 0px
  mono-md:
    fontFamily: "JetBrains Mono"
    fontSize: 16px
    fontWeight: 500
    lineHeight: 24px
    letterSpacing: 0px
  mono-sm:
    fontFamily: "JetBrains Mono"
    fontSize: 14px
    fontWeight: 500
    lineHeight: 20px
    letterSpacing: 0px
```

## Layout & Spacing

Desktop screens use a centered max-width container (`1200px`) with `24px` page margins and an 8px spacing scale (`4px` half-step for micro-adjustments). Multi-column desktop layouts (such as the Guide directory + floor panel, or Sign-in split screen) collapse cleanly into single-column stacks on tablet and mobile (`390px`), keeping the fixed bottom emergency bar unobstructed.

```yaml
spacing:
  xs: 4px
  sm: 8px
  md: 16px
  lg: 24px
  xl: 32px
  2xl: 48px
```

## Elevation & Depth

Hierarchy relies on whitespace, surface contrast (`#FFFFFF` vs `#F7F8FA`), and `1px` `#E3E7EE` borders rather than drop shadows. Only transient overlays (the slide-over reminder panel and dropdown menus) use a subtle, crisp border with minimal elevation. Overdue or due rows use a `3px` solid `#D92D20` left border on a white background—never a colored row fill.

## Shapes

All interactive controls, inputs, cards, and panels use a consistent `8px` corner radius (`rounded-DEFAULT` / `rounded-lg`), with `4px` reserved for compact badges and `9999px` for status pills.

```yaml
rounded:
  sm: 4px
  DEFAULT: 8px
  md: 8px
  lg: 8px
  full: 9999px
```

## Motion & Micro-interaction

Transitions are calm, brief, and strictly functional—limited to background, border-color, and opacity changes. No looping animations, pulsing dots, or decorative motion.

```yaml
motion:
  state-change:
    duration: 120ms
    delay: 0ms
    timingFunction: ease-out
  panel-enter:
    duration: 200ms
    delay: 0ms
    timingFunction: cubic-bezier(0.2, 0, 0, 1)
```

## Voice & Content Strategy

Copy is plain, calm, and direct, written in sentence case. Action buttons use clear verb phrases (`Add reminder`, `Mark given`, `Check done`, `Hear again`). Every screen displays the non-medical-advice footer note and the fixed emergency bar. Never store or display patient names, phone numbers, or medical records—use bed or ward codes only.

## Components

Component implementations live as individual HTML sticker sheet files in
`components/`. Each file contains the canonical, styled HTML components with
`<!-- COMPONENT: name -->` comment markers. Read each file before use.

- **Alert** → `@components/alert.html` — `alert-info`
- **Button** → `@components/button.html` — `button-primary`, `button-icon`, `button-with-icon`
- **Input Field** → `@components/input-field.html` — `input-field-text`, `input-field-icon`
- **Table** → `@components/table.html` — `table-standard`, `table-interactive`, `table-selectable`
- **Typography** → `@components/typography.html` — `typography-display`, `typography-body`, `typography-label`

## Do's and Don'ts

- **Do** keep pure light mode (`#FFFFFF` / `#F7F8FA`), `8px` corners, `1px` `#E3E7EE` borders, and minimum `44px` touch targets.
- **Do** support RTL (`dir="rtl"`) automatically when Urdu (`ur`) is selected.
- **Don't** use dark mode, neon glows, purple-to-blue gradients, emoji, decorative blobs, three identical feature cards, or centered gradient hero headlines.
- **Don't** use colored row backgrounds for overdue reminders or bed checks; use a `3px` solid `#D92D20` left border on white.
