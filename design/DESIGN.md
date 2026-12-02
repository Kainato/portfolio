---
name: Obsidian Engineering
colors:
  surface: '#0f131c'
  surface-dim: '#0f131c'
  surface-bright: '#353942'
  surface-container-lowest: '#0a0e16'
  surface-container-low: '#181c24'
  surface-container: '#1c2028'
  surface-container-high: '#262a33'
  surface-container-highest: '#31353e'
  on-surface: '#dfe2ee'
  on-surface-variant: '#bbc9cd'
  inverse-surface: '#dfe2ee'
  inverse-on-surface: '#2c3039'
  outline: '#859397'
  outline-variant: '#3c494c'
  surface-tint: '#2fd9f4'
  primary: '#8aebff'
  on-primary: '#00363e'
  primary-container: '#22d3ee'
  on-primary-container: '#005763'
  inverse-primary: '#006877'
  secondary: '#9ddf2e'
  on-secondary: '#213600'
  secondary-container: '#83c300'
  on-secondary-container: '#304b00'
  tertiary: '#b6e2ff'
  on-tertiary: '#00354a'
  tertiary-container: '#68cbff'
  on-tertiary-container: '#005574'
  error: '#ffb4ab'
  on-error: '#690005'
  error-container: '#93000a'
  on-error-container: '#ffdad6'
  primary-fixed: '#a2eeff'
  primary-fixed-dim: '#2fd9f4'
  on-primary-fixed: '#001f25'
  on-primary-fixed-variant: '#004e5a'
  secondary-fixed: '#b2f746'
  secondary-fixed-dim: '#98da27'
  on-secondary-fixed: '#121f00'
  on-secondary-fixed-variant: '#334f00'
  tertiary-fixed: '#c4e7ff'
  tertiary-fixed-dim: '#7bd0ff'
  on-tertiary-fixed: '#001e2c'
  on-tertiary-fixed-variant: '#004c69'
  background: '#0f131c'
  on-background: '#dfe2ee'
  surface-variant: '#31353e'
typography:
  headline-xl:
    fontFamily: Space Grotesk
    fontSize: 48px
    fontWeight: '700'
    lineHeight: 56px
    letterSpacing: -0.03em
  headline-xl-mobile:
    fontFamily: Space Grotesk
    fontSize: 32px
    fontWeight: '700'
    lineHeight: 40px
    letterSpacing: -0.02em
  headline-lg:
    fontFamily: Space Grotesk
    fontSize: 36px
    fontWeight: '700'
    lineHeight: 44px
    letterSpacing: -0.025em
  headline-lg-mobile:
    fontFamily: Space Grotesk
    fontSize: 26px
    fontWeight: '700'
    lineHeight: 34px
    letterSpacing: -0.02em
  headline-md:
    fontFamily: Space Grotesk
    fontSize: 24px
    fontWeight: '600'
    lineHeight: 32px
    letterSpacing: -0.015em
  headline-sm:
    fontFamily: Space Grotesk
    fontSize: 18px
    fontWeight: '600'
    lineHeight: 26px
    letterSpacing: -0.01em
  body-lg:
    fontFamily: Inter
    fontSize: 18px
    fontWeight: '400'
    lineHeight: 28px
  body-md:
    fontFamily: Inter
    fontSize: 15px
    fontWeight: '400'
    lineHeight: 24px
  body-sm:
    fontFamily: Inter
    fontSize: 13px
    fontWeight: '400'
    lineHeight: 20px
  code-lg:
    fontFamily: JetBrains Mono
    fontSize: 14px
    fontWeight: '500'
    lineHeight: 22px
  code-sm:
    fontFamily: JetBrains Mono
    fontSize: 12px
    fontWeight: '400'
    lineHeight: 18px
    letterSpacing: 0.02em
  label-code:
    fontFamily: JetBrains Mono
    fontSize: 11px
    fontWeight: '600'
    lineHeight: 16px
    letterSpacing: 0.08em
rounded:
  sm: 0.25rem
  DEFAULT: 0.5rem
  md: 0.75rem
  lg: 1rem
  xl: 1.5rem
  full: 9999px
spacing:
  gutter: 1.5rem
  gutter-mobile: 1rem
  margin: 3rem
  margin-mobile: 1.25rem
  space-xs: 0.25rem
  space-sm: 0.5rem
  space-md: 1rem
  space-lg: 1.5rem
  space-xl: 2.5rem
---

## Brand & Style

This design system delivers a high-density, precise software engineering environment tailored for elite developer portfolios and technical artifacts. It rejects frivolous ornamentation, generic tech minimalism, and stock imagery in favor of pure technical clarity, mechanical discipline, and deliberate computational hierarchy.

The aesthetic fuses modern dark-mode ergonomics with an IDE-inspired visual grammar:
- **Atmosphere:** Deep obsidian canvas, modular technical surfaces, ambient grid overlays, and tactical neon highlights.
- **Tone:** Methodical, high-performance, developer-first, and uncompromisingly technical.
- **Visual Cadence:** Laser-sharp 1px structural framing, monospace metadata signaling (`// architecture`, `[v2.4.0]`), targeted electric cyan glows, and live telemetry signals.

## Colors

The palette is engineered around high dark-field contrast and strict WCAG AA legibility against deep optical black:

- **Canvas & Backdrops:**
  - Base Background: `#0B0F17` (Deep Obsidian)
  - Surface Tier 1 (Cards, Code Blocks): `#121826`
  - Surface Tier 2 (Hover States, Input Wells): `#1A2234`
  - Structural Borders: `#1F2937`
  - Subtle Grid Lines: `rgba(31, 41, 55, 0.45)`

- **Accent (Electric Cyan - `#22D3EE`):**
  - Primary interactive drivers: terminal prompts, primary CTAs, active tab strokes, and diffuse optical glows (`rgba(34, 211, 238, 0.15)`).
  - Hover state tint: `#67E8F9`.

- **Telemetry & Status (Lime Green - `#A3E635`):**
  - Reserved strictly for micro-status indicators: "Available for Hire" pulse dots, green build passes, and live server indicators. Never used for general buttons or decorative fills.

- **Typography & Data Neutrals:**
  - High Emphasis Text: `#F9FAFB`
  - Secondary / Body Text: `#9CA3AF`
  - Tertiary / Monospace Comments (`// comment`): `#4B5563`

## Typography

The typography architecture implements a strict three-tier role separation:

1. **Headlines (`Space Grotesk`):** Used for site headings, hero value propositions, and project titles. Its geometric, technical quirks provide distinct structural presence without veering into playful or casual aesthetics.
2. **Body & Prose (`Inter`):** Drives multi-line documentation, project descriptions, and articles. Ensures neutral, highly legible reading with optical clarity against dark backdrops.
3. **Metadata, Tags & Code (`JetBrains Mono`):** Applied to code snippets, section hashes (`#01_experience`), directory paths, commit timestamps, and comment-style metadata (`// stack`). Always renders with precise mechanical spacing.

## Layout & Spacing

The layout is built upon an 8pt architectural rhythm combined with a 12-column responsive fluid grid:

- **Desktop (1024px+):** Max-width container of `1280px`, `1.5rem` (24px) gutters, and `3rem` (48px) lateral margins. Layouts emphasize side-by-side terminal/preview viewports and multi-column architecture cards.
- **Tablet (768px - 1023px):** 8-column layout with `1.5rem` gutters and `2rem` outer margins.
- **Mobile (<768px):** 4-column layout with `1rem` gutters and `1.25rem` margins. Complex engineering diagrams reflow into vertically stacked collapsible panels.
- **Grid Accent Lines:** Section containers optionally sit on top of a low-opacity SVG background grid (`32px` cell dimension with `rgba(31, 41, 55, 0.3)` line color), framed by razor-thin borders.

## Elevation & Depth

Depth is defined through disciplined surface tinting, precision 1px borders, and localized photon emission rather than heavy dropshadows:

- **Level 0 (Canvas):** `#0B0F17`. Deepest background plane, optionally textured with the subtle technical grid.
- **Level 1 (Card & Module Resting):** `#121826` with a crisp `1px solid #1F2937` border. Zero blurred shadow in resting state.
- **Level 2 (Interactive Hover / Floating Panels):** `#1A2234` with border transitioning to `rgba(34, 211, 238, 0.4)`. Accompanied by a controlled ambient cyan bloom: `0 8px 30px -4px rgba(34, 211, 238, 0.12)`.
- **Level 3 (Modals / Terminal Overlays):** `#0F1420` surface with `1px solid #374151` and a heavy backdrop blur (`backdrop-filter: blur(12px) bg-opacity-80`) plus a deep ambient shadow: `0 20px 50px rgba(0, 0, 0, 0.7)`.

## Shapes

The interface specifies a uniform `12px` (`0.75rem` / `rounded-lg`) corner curvature across cards, modal containers, and interactive elements.

- **Primary Radius (`12px`):** Applied systematically to cards, code playground frames, dialogs, and outer container modules.
- **Micro Radius (`6px`):** Applied to internal chips, code badges, tooltips, and nested input controls to preserve geometric concentricity.
- **Pill Radius (`9999px`):** Reserved exclusively for live telemetry status indicators (e.g., availability indicators).

## Components

### Buttons
- **Primary Action:** Solid Electric Cyan (`#22D3EE`) fill with deep ink text (`#0B0F17`), `font-weight: 600`, `12px` radius. Hover introduces a bright `#67E8F9` shift and a `0 0 20px rgba(34, 211, 238, 0.4)` glow.
- **Secondary / Ghost Action:** Surface `#121826` fill, `1px solid #1F2937`, text in `#F9FAFB`. Hover shifts border to `#22D3EE` and text to `#22D3EE`.
- **Monospace Terminal Action:** Transparent fill, `JetBrains Mono` font, cyan terminal prompt `>` prefix, text in `#9CA3AF`, hover shifts to `#F9FAFB` with text-underline.

### Cards & Project Artifacts
- Built with `#121826` background, `1px solid #1F2937`, and `12px` border radius.
- Headers display code-styled category markers (e.g., `// sys-arch` in `JetBrains Mono` `#4B5563`).
- Interactive cards feature a subtle gradient edge on hover via a cyan highlight border.

### Status Badges & Live Indicators
- **Availability Dot:** `8px` circle with Lime Green (`#A3E635`) center and an animated pulse wave (`rgba(163, 230, 53, 0.4)`).
- **Badge Container:** Pill-shaped, `#121826` background, `1px solid rgba(163, 230, 53, 0.3)`, text in `JetBrains Mono` at `11px`.

### Tech Chips & Tags
- Used for tech stack lists (e.g., `TypeScript`, `Rust`, `Kubernetes`).
- Renders with `#0B0F17` background, `1px solid #1F2937`, `6px` radius, and `12px` `JetBrains Mono` `#9CA3AF`.

### Inputs & Terminal Fields
- Dark well background `#0B0F17`, `1px solid #1F2937`, `12px` radius.
- Focus switches border to `#22D3EE` with a tight `0 0 0 2px rgba(34, 211, 238, 0.2)` ring.
- Placeholder text in `#4B5563` monospace.

### Checkboxes & Radios
- Square (`6px` radius) and circular controls built with `1px solid #374151` over `#0B0F17`.
- Checked state triggers `#22D3EE` background with an ink `#0B0F17` checkmark.