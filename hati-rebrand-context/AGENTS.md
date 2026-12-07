# Hati rebrand instructions

Scope: visual rebrand only; integrate into the existing app. This folder is reference material, not a new application. When invoked from the project root, explicitly read this file and the files below; do not overwrite existing root AGENTS.md instructions.

## Sources and precedence
1. Preserve repository constraints and business logic.
2. HATI_BRAND_GUIDELINES.md defines the design system. The exact approved navy wordmark and canonical otter images in assets/references are the authority for geometry and mascot identity. Green palette replaces navy for new branding. Concept boards are supporting references, not screen requirements.
3. tokens/hati.css and tokens/hati.tokens.json provide implementation defaults; adapt to the existing stack. Do not blindly import the example global styles.
4. Read assets/ASSET_MANIFEST.json before using artwork. Only the approved geometry and mascot appearance are authoritative. No verified vector masters or isolated mascot sprites are supplied.

## Workflow
- Inspect repository, theme, routes, existing assets, dependencies, and tests. Identify the current design and map existing screens to the guide.
- Implement centralized tokens and shared components first, then apply to existing screens and responsive states. Preserve auth, data, routes, APIs, persistence, calculations, validation and settlement logic. No new financial features or invented values.
- Use Inter (or existing accessible fallback), flat emerald palette, clear hierarchy and minimal editorial styling. No gradients, glassmorphism, generic 3D art, sporty typography or visual clutter. Texture is for marketing only, and remains a requested treatment, not a final supplied asset.
- Use logo and mascot consistently. Do not use the full campaign as an in-app mascot. Do not recreate the custom mark with a standard letter. Report missing production assets; retain existing assets temporarily if needed.
- Run actual available checks and review rendered UI, including empty/loading/error states, contrast, long values, keyboard and mobile layout. Use ACCEPTANCE_CHECKLIST.md. Summarize changes, test results, deviations, and outstanding assets.
