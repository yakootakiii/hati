# hati — Brand identity & app implementation guide

**Version:** 1.0 · December 2026  
**Product:** Shared-expense management app  
**Purpose:** Source of truth for redesigning the existing app without changing its business logic.

## 1. Brand foundation

- **Name:** `hati` (always lowercase in the wordmark). Filipino for dividing or sharing.
- **Category:** Consumer fintech / shared-expense management. Do not imply that hati is a bank, card issuer, wallet or payment processor unless the app actually supports those services.
- **Promise:** Make shared expenses effortless, so money does not complicate relationships.
- **Primary tagline:** Split expenses. Stay connected.
- **Secondary tagline:** Share more. Stress less.
- **Campaign headline:** Good times. Fair shares.
- **Audience:** Friends, couples, students, roommates, families and travel groups, with a Filipino-first sensibility.
- **Personality:** Modern, trustworthy, approachable, confident, friendly and quietly playful.
- **Principles:** Clarity over decoration; fairness over financial jargon; warmth without childishness; distinctive simplicity over generic fintech imagery.

## 2. Visual direction

Use an editorial, typography-led design with generous whitespace, strong contrast, asymmetric compositions where appropriate, and solid flat color blocks. The split `h` is the recurring visual motif. Make layouts dynamic through scale, cropping, contrast and alignment, not through visual clutter.

**Avoid:** gradients, glassmorphism, excessive shadows, generic 3D illustrations, decorative waves unrelated to the logo, floating coins everywhere, sporty italic typography, overcrowded bento cards, fake financial products, and generic AI-looking promotional collages. The earlier brand boards are conceptual references, not production UI specifications.

Use a restrained subtle paper grain on cream/off-white **marketing** backgrounds (the latest requested refinement); do not texture functional UI surfaces, text or financial data. The texture treatment has not yet been approved as a rendered asset.

## 3. Logo system

The approved logo is the lowercase `hati` wordmark with a bold custom `h`: a diagonal negative-space split and two small receipt-like notches along the lower edge. The mark expresses both division and shared bills. The `ati` lettering is upright, bold and geometric. Do not substitute a normal typed letter h for the logo or recreate the mark with a generic receipt icon.

| Variant | Treatment | Usage |
|---|---|---|
| Primary | Hati Green wordmark on white or soft cream | Website, onboarding, light app header |
| Reversed | White wordmark on Hati Green | Splash screen, dark brand surfaces |
| Standalone mark | Custom split h | App icon, favicon, compact brand placements |
| Monochrome | Solid black/deep ink or white | Single-color reproduction |
| Original approved artwork | Deep navy wordmark on white | Reference for exact geometry |

### Usage rules

- Preserve the approved silhouette, split angle, receipt notches, proportions and spacing. Recolor only as a flat solid fill.
- Use generous clear space; proposed minimum: one-quarter of the mark height on all sides.
- Proposed minimum digital width: 80 px for wordmark, 24 px for mark; verify legibility at actual rendering size.
- For launcher assets use the standalone mark centered on a solid green field with sufficient safe area; let the platform apply its own mask.
- Export a 600 × 600 PNG for the original requested square logo use case, plus appropriate platform sizes. Use vector SVG masters for scalable web artwork when prepared.
- Do not stretch, rotate, add outlines, shadows or gradients, or remove the signature split.
- Never redraw the brand logo using text/CSS or an icon library as a substitute for the master asset.

## 4. Brand color palette

The emerald palette was established in the brand identity concept after approval of the navy logo. Preserve its geometry while using this green system for new branding.

| Token | Hex | Role |
|---|---|---|
| `brand.primary` | `#0B5D4B` | Hati Green: primary actions, branding, key financial summaries |
| `brand.accent` | `#4EC19A` | Fresh Mint: decorative accents and positive highlights |
| `brand.soft` | `#E6F7F1` | Soft Mint: subtle panels, icon backgrounds, selected states |
| `brand.ink` | `#0D1F1A` | Deep Ink: primary text, dark surfaces |
| `brand.white` | `#FFFFFF` | Pure White: default app background and reversed logo |

### Proposed implementation extensions

These are practical UI defaults, not previously approved new brand colors. Adjust only when necessary for accessibility or platform needs.

| Token | Hex | Role |
|---|---|---|
| `surface.canvas` | `#FFFFFF` | Main app canvas |
| `surface.subtle` | `#F5F8F6` | Secondary app surface |
| `surface.marketing` | `#F7F3EB` | Warm cream campaign background |
| `text.primary` | `#0D1F1A` | Main text |
| `text.secondary` | `#50635B` | Supporting text |
| `border.default` | `#D9E4DE` | Separators and input borders |
| `status.success` | `#0B5D4B` | Owed to you / success |
| `status.successBg` | `#E6F7F1` | Positive status surface |
| `status.danger` | `#B42318` | You owe / validation error |
| `status.dangerBg` | `#FDECEA` | Error surface |
| `status.warning` | `#805400` | Warning text |
| `status.warningBg` | `#FFF4D6` | Warning surface |
| `status.info` | `#235789` | Informational text |
| `status.infoBg` | `#EAF2FA` | Information surface |
| `focus.ring` | `#0B5D4B` | Keyboard focus indicator |

Use white on Hati Green, Deep Ink on Fresh Mint, and Deep Ink or Hati Green on Soft Mint. Do not use Fresh Mint as small text on white. Avoid color-only meaning: show signed amounts and explicit labels. Check WCAG 2.2 AA contrast (4.5:1 normal text, 3:1 large text and relevant non-text controls). A pale decorative border is not sufficient as the only visible control boundary; use a stronger border when needed. Dark mode is optional; do not introduce it during the redesign unless supported by the existing app or explicitly requested.

## 5. Typography

**Family:** Inter — https://fonts.google.com/specimen/Inter

Fallback: system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif. Use locally bundled Inter or the existing platform font-loading mechanism. Never substitute Inter for the custom wordmark.

| Style | Size / line height (proposed) | Weight |
|---|---|---|
| Display / marketing | 48 / 52 | 700 |
| Large balance | 32 / 40 | 600 |
| Screen title | 28 / 36 | 700 |
| Section heading | 22 / 28 | 600 |
| Card title | 18 / 24 | 600 |
| Body | 16 / 24 | 400 |
| Button | 16 / 20 | 600 |
| Label | 14 / 20 | 500 |
| Caption | 12 / 16 | 400–500 |

Use relative/scalable units on native platforms; allow system text scaling. Use tabular numerals for balances, tables and amounts, and right-align comparable monetary figures. Keep headings short and sentence case. Avoid all caps except short optional labels. Keep UI typography upright rather than sporty italic.

## 6. Official mascot — hati otter

The user selected the otter from capybara, otter and penguin concepts and approved the illustrated waving otter as the canonical look. The saved visual reference is named **hati mascot**.

### Character model

- Chubby, rounded silhouette; warm medium brown fur; cream muzzle and large cream belly.
- Small round ears, dark oval nose, closed smiling crescent eyes, two whisker strokes on each cheek, and a joyful open mouth with warm coral tongue.
- Thick, smooth dark-brown outlines, short rounded limbs, rounded tail, friendly proportions.
- Signature deep-green crossbody sling bag with the **white custom split h logo**, including receipt notches. Keep the bag and logo consistent, even in alternate poses.
- Canonical pose: cheerful raised-paw wave, other paw near bag, seated or stepping pose as in approved campaign.
- Use flat illustration, subtle controlled tonal shading where helpful, no shiny 3D plastic effects. Keep expression, proportions and outline weight consistent.

Proposed supporting illustration colors (not sampled or locked): fur `#B97950`, cream `#FFE5BD`, outline `#30241D`, tongue `#E87961`, bag `#0B5D4B`, logo `#FFFFFF`.

### Usage in app

| Context | Pose / behavior |
|---|---|
| Welcome / onboarding | Waving, introducing hati |
| Empty group list | Friendly otter waiting with bag |
| Empty expense list | Holding a blank receipt |
| Expense added | Small celebratory gesture |
| All settled | Happy otter with checkmark |
| Error / offline | Calm, helpful expression; never mock the user |
| Marketing | Large expressive hero paired with short copy |

The mascot should not replace functional icons, obscure balances, appear on every card, or make debt reminders feel childish. No guilt, shame or exaggerated distress. Provide accessible alternative text when meaningful; decorative illustrations should be ignored by assistive technology.

### Reusable illustration brief

> Use the approved hati mascot reference: chubby warm-brown otter, cream muzzle and belly, round ears, dark oval nose, two whisker strokes per cheek, thick dark outlines, short limbs, and green crossbody sling bag bearing the exact white split lowercase h with receipt-like notches. Keep the same proportions and character identity. Create the requested pose as a clean flat editorial illustration with restrained shading, transparent or solid background, no unrelated props, no additional text, no gradients and no 3D rendering.

## 7. Layout and component foundations

Use an 8-point spacing system, with 4 px half-steps for compact elements. The following dimensions are implementation defaults, not a mandate to override platform accessibility or existing layout constraints.

| Token | Value |
|---|---|
| Spacing | 4, 8, 12, 16, 24, 32, 40, 48, 64 |
| Screen horizontal padding | 16–24 px |
| Card padding | 16–24 px |
| Section gap | 24–32 px |
| Small radius | 8 px |
| Button / input radius | 12 px |
| Card radius | 16 px |
| Large panel radius | 24 px |
| Touch target | at least 44 × 44 logical px; prefer 48 × 48 on Android |
| Icon size | 20–24 px |
| Icon stroke | 1.75–2 px |
| Primary button height | 48 px minimum, expand with text |
| Input height | 48 px minimum, expand with text |

Use Lucide-style outline icons (https://lucide.dev/) or equivalent existing platform icons with consistent stroke and size. Do not introduce an icon library if the current one is already suitable. Use solid color fills, thin dividers, minimal/no shadows, and clear alignment. Reserve pill shapes for short status chips; avoid wrapping every item in a card.

### Component rules

- **Primary button:** green fill, white label, 12 px radius; clear pressed, focus, disabled and loading states.
- **Secondary button:** white/transparent fill, green text and sufficiently contrasting green border.
- **Tertiary action:** text or outline icon; accessible label and tap target.
- **Destructive action:** red label or fill with confirmation for irreversible changes.
- **Inputs:** visible persistent labels, helpful placeholders, inline errors and keyboard focus. Use numeric keypad for amount fields where available.
- **Cards:** white or soft mint, subtle separation, 16 px radius. Do not use decorative gradients or heavy elevation.
- **Balance card:** green background, white large amount, supporting owe/owed breakdown. Avoid green-on-green low contrast.
- **Expense rows:** category icon, expense name, payer/date, amount and optional split details. Keep amounts aligned.
- **Navigation:** Home, Groups, Activity, Settings (illustrative labels; retain existing routes if different). Active state uses green plus a visible indicator or label emphasis.
- **Chips:** short status labels such as Settled, Pending, You owe, You are owed.
- **Dialogs/sheets:** plain clear heading, short description, explicit actions, accessible focus management.
- **Empty states:** short helpful message, one next step, optional small mascot.
- **Loading:** skeletons or simple progress indicators; no invented balances. Respect reduced-motion preferences.
- **Errors:** preserve entered data, explain the problem and offer a retry where appropriate.

## 8. Screen-by-screen adaptation

Apply these patterns only to screens and features present in the existing app. This guide does not authorize creating new payment services, APIs, routes or storage models.

| Screen | Brand treatment |
|---|---|
| Splash | Solid Hati Green, white approved wordmark or mark centered |
| Login / registration | Clean white canvas, clear form labels, green CTA, optional small mascot |
| Onboarding | Cream or soft mint, short headlines, mascot used selectively, clear next/skip actions |
| Home | Prominent balance card, add expense action, group list, uncluttered navigation |
| Groups | Readable group names/member counts, signed net balances, simple list layout |
| Group detail | Group heading, summary, members, expense history and existing actions |
| Add/edit expense | Amount first, description, payer, group, split controls; visible validation and total reconciliation |
| Split details | Show each participant and amount; indicate split type only if supported; ensure shares sum to total |
| Settle up | Clear payer, recipient and amount; do not imply money movement when recording a settlement only |
| Activity | Chronological expense/settlement records with clear status, dates and amounts |
| Reports | Existing analytics with readable labels, accessible charts and restrained green accents |
| Settings | Simple grouped rows, profile preferences, currency and account controls if supported |
| Error / empty / success | Appropriate message and action; mascot is optional support, never a substitute for text |

### Illustrative dashboard hierarchy

1. Header with compact hati mark and existing profile/notification actions.
2. `Your balance` — e.g. `+₱1,250.00`.
3. `You are owed` — `₱2,000.00`; `You owe` — `₱750.00`.
4. Primary `Add expense` and secondary `Settle up` (if supported).
5. `Your groups` with group title, member count and signed balance.
6. Existing navigation.

The sample amounts are illustrative only, not actual user data or hardcoded defaults. Keep all calculations and amounts driven by the existing application state.

## 9. Financial data and localization

- Use Philippine peso `₱` as the default presentation when the existing app uses PHP; preserve any existing multi-currency support.
- Use locale-aware formatting (e.g. `Intl.NumberFormat('en-PH', { style: 'currency', currency: 'PHP' })` on web) and the actual transaction currency.
- Example: `₱1,250.00`; net positive `+₱1,250.00`; net negative `−₱750.00`; zero `₱0.00` / `All settled`.
- Pair signs and status colors with explicit text. Keep amount precision and rounding rules consistent with the underlying model.
- Do not convert currencies, change split calculations, or modify persistence as part of the visual redesign.
- Use existing localization support. Filipino copy may be used for marketing; keep core interface language consistent unless translations are available.

## 10. Brand voice and microcopy

Sound like a helpful, financially responsible friend. Short, plain, warm, nonjudgmental. Avoid corporate jargon, excessive emojis and forced slang. Use sentence case.

| Instead of | Use |
|---|---|
| Outstanding financial obligations | You owe |
| Debtor information | Who owes you |
| Create expense distribution | Split an expense |
| Initiate payment settlement | Settle up |
| Transaction successfully processed | Expense added / You're all settled! (only when true) |
| No records found | No expenses yet |
| An error has occurred | Couldn't save your expense. Try again. |

Suggested UI copy:

- Empty groups: `Good times start with a group.` / `Create a group to start sharing expenses.`
- Empty expenses: `No expenses yet.` / `Add your first expense to get started.`
- Success: `Expense added.`
- Settled: `You're all settled!`
- Offline: `You're offline. Check your connection and try again.` (adapt to actual offline behavior).
- Confirmation: `Delete this expense?` / Explain the actual consequences before confirming.
- Reminder: `A friendly reminder: you have an unsettled balance.`

## 11. Campaign and marketing system

- Preferred advertising format: 4:3 landscape for the established campaign direction.
- Use the approved wordmark, canonical otter and oversized cropped split-h motif. Keep generous negative space and editorial composition; one clear headline and optional supporting copy.
- Palette: deep green, fresh mint, warm cream and the mascot's brown/cream tones. Add fine paper grain only on cream/white marketing surfaces, as requested; no gradient fills.
- Avoid actual UI screens in the 4:3 campaign, as requested. Do not show fake debit cards or other unsupported product offerings.
- Headline options: `Split expenses. Stay connected.`; `Good times. Fair shares.`; `Less math. More memories.`; `Share more. Stress less.`; `Life is better shared.`
- Supporting copy: `The simple way to share and manage expenses with any group.`
- Only show download badges, availability, savings claims or payment features when verified.

## 12. Developer-ready design tokens

The following CSS is a framework-neutral web example. For Flutter, React Native, native Android/iOS or another stack, map these values to the existing theme system rather than adding CSS to an incompatible app.

```css
:root {
  --hati-primary: #0B5D4B;
  --hati-accent: #4EC19A;
  --hati-soft: #E6F7F1;
  --hati-ink: #0D1F1A;
  --hati-white: #FFFFFF;
  --hati-canvas: #FFFFFF;
  --hati-surface: #F5F8F6;
  --hati-marketing-cream: #F7F3EB;
  --hati-text: #0D1F1A;
  --hati-text-muted: #50635B;
  --hati-border: #D9E4DE;
  --hati-success: #0B5D4B;
  --hati-success-bg: #E6F7F1;
  --hati-danger: #B42318;
  --hati-danger-bg: #FDECEA;
  --hati-warning: #805400;
  --hati-warning-bg: #FFF4D6;
  --hati-info: #235789;
  --hati-info-bg: #EAF2FA;
  --hati-focus: #0B5D4B;
  --hati-font: Inter, system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;
  --space-1: 4px;
  --space-2: 8px;
  --space-3: 12px;
  --space-4: 16px;
  --space-6: 24px;
  --space-8: 32px;
  --space-10: 40px;
  --space-12: 48px;
  --space-16: 64px;
  --radius-sm: 8px;
  --radius-control: 12px;
  --radius-card: 16px;
  --radius-panel: 24px;
  --control-min-height: 48px;
  --touch-min: 44px;
}
body { font-family: var(--hati-font); color: var(--hati-text); background: var(--hati-canvas); }
.money { font-variant-numeric: tabular-nums; }
.hati-button-primary {
  background: var(--hati-primary); color: var(--hati-white);
  border: 1px solid var(--hati-primary); border-radius: var(--radius-control);
  min-height: var(--control-min-height); padding: 12px 16px;
  font: 600 1rem/1.25 var(--hati-font);
}
.hati-button-primary:disabled { background: #D9E4DE; color: #50635B; border-color: #D9E4DE; cursor: not-allowed; }
.hati-button-primary:active:not(:disabled) { background: #084738; }
:focus-visible { outline: 2px solid var(--hati-focus); outline-offset: 3px; }
.hati-card { border: 1px solid var(--hati-border); border-radius: var(--radius-card); padding: var(--space-4); background: var(--hati-white); }
.hati-balance-card { background: var(--hati-primary); color: var(--hati-white); border-radius: var(--radius-card); padding: var(--space-6); }
@media (prefers-reduced-motion: reduce) {
  .hati-decorative-motion { animation: none; transition: none; }
}
```

For a focus ring on a green or dark surface, use a contrasting light ring with a suitable offset. Adapt selectors to actual component names. The snippet is a starting point, not a full replacement stylesheet.

## 13. Asset organization and status

Suggested project layout (these are **target filenames**, not files already supplied):

```text
assets/brand/
  logo/
    hati-wordmark-primary.svg
    hati-wordmark-white.svg
    hati-wordmark-mono.svg
    hati-mark.svg
    hati-mark-white.svg
    hati-logo-600.png
  mascot/
    hati-otter-wave.png
    hati-otter-empty.png
    hati-otter-success.png
    hati-otter-error.png
  campaign/
    hati-campaign-4x3.png
    cream-paper-grain.webp
  fonts/
    Inter-Variable.woff2
```

### Existing visual references from the design conversation

| Reference | Original image filename | Status |
|---|---|---|
| Approved wordmark geometry | `a_clean_minimalist_logo_on_a_white_background_th.png` | Approved concept; navy raster reference |
| First full identity board | `a_clean_modern_brand_identity_presentation_board.png` | Palette and typography reference; conceptual mockup |
| Refined brand presentation | `a_polished_modern_brand_identity_mockup_for_hati.png` | Concept; not production assets |
| Canonical mascot campaign | `a_clean_flat_vector_illustration_in_a_branded_sty.png` | User-selected otter appearance and layout reference |

The mascot campaign is a composite, not an isolated transparent asset. The older `hati_logo_600x600.png` is from the initial rejected logo direction and must NOT be reused as the final mark. Prepare clean production exports from the approved artwork; do not extract a low-quality screenshot or assume an SVG master already exists. Alternate mascot poses and textured campaign artwork still require production and review. No assets are embedded in this Markdown file.

## 14. Accessibility, responsiveness and quality

- Preserve screen-reader labels, semantic headings, keyboard navigation, visible focus and accessible errors.
- Maintain AA contrast; verify rendered controls in all states and themes.
- Support text scaling, long names, large balances, narrow screens and landscape where appropriate. Do not clip monetary values or truncate critical instructions.
- Use accessible touch targets, safe-area insets and existing platform conventions.
- Provide visible labels in addition to color and icons. Use meaningful alt text for informative mascot art and empty alt text for decorative art on web.
- Respect reduced motion; keep animation optional and short (suggested 150–250 ms for UI transitions).
- Keep asset size appropriate; avoid shipping full marketing posters as in-app mascot illustrations.

## 15. Implementation instructions for a coding agent

Use this guide as the design source of truth when modifying the existing hati app.

1. Inspect the repository first: framework, theme, routes, reusable components, assets, data flow, platform targets and existing test commands. Do not assume the technology stack.
2. Record which screens exist and identify inconsistent styling, old colors, duplicated tokens and hardcoded copy. Map the guide onto the current architecture.
3. Centralize brand tokens in the existing theme/configuration mechanism. Reuse existing components and dependencies where possible. Load Inter with the project's existing font approach.
4. Integrate only approved logo and mascot assets that are actually present. If missing, leave a clearly identified temporary placeholder or retain current artwork and report the required files. Never claim placeholders are official assets.
5. Update reusable buttons, inputs, navigation, cards, rows, status indicators, typography, spacing and icon treatments before modifying individual screens.
6. Apply the screen-specific hierarchy and copy to existing functionality. Do not add fake screens, mock balances, invented transactions, payment features or unsupported claims.
7. Preserve authentication, backend contracts, database schema, business logic, expense splitting, currency behavior, validation, state management and navigation behavior. Any necessary functional change must be separately explained and authorized.
8. Test existing flows (login, registration, group management, expense creation/editing, split calculations, settlement and navigation, as applicable). Run existing lint, build, typecheck and tests; do not report checks as passed unless actually run.
9. Review actual rendered screens at representative viewport sizes, accessibility settings and loading/error/empty states. Check contrast, overflow, amount formatting and asset consistency.
10. Provide a concise change summary, files changed, tests run, remaining asset dependencies and deviations from this guide. Do not silently replace approved brand decisions.

### Copy-paste coding prompt

> Redesign the existing hati app using HATI_BRAND_GUIDELINES.md as the source of truth. Inspect the current repository and preserve its framework, architecture, routes, API contracts, authentication, persistence, expense-splitting calculations and other business logic. Centralize the visual design tokens, apply the green palette and Inter typography, update shared components before individual screens, and use the approved split-h logo and canonical chubby otter only where matching assets are available. Keep the UI clean, editorial, accessible, responsive and free of gradients and unnecessary decoration. Do not introduce fake balances, payment capabilities or unrelated features. Use the current platform conventions and report missing assets instead of inventing official artwork. Run existing tests/build/lint checks where available and summarize the changed files, verification results and remaining issues.

## 16. Acceptance checklist

- [ ] Correct approved split-h wordmark and mark; no obsolete logo.
- [ ] Hati Green, Fresh Mint, Soft Mint, Deep Ink and White consistently used.
- [ ] Inter typography or justified platform fallback; tabular monetary figures.
- [ ] Consistent spacing, controls, radii, icon weights and visual hierarchy.
- [ ] Canonical otter design and green logo bag preserved wherever mascot appears.
- [ ] No unnecessary gradients, glass effects, fake financial products or generic artwork.
- [ ] Clear, friendly, accurate microcopy; Filipino peso formatting where applicable.
- [ ] Balance, debt and error states readable without relying on color alone.
- [ ] Responsive layouts, keyboard/focus support, accessible controls and contrast verified.
- [ ] Existing routes, data and functionality preserved; no hardcoded demonstration values.
- [ ] Missing production assets identified; no conceptual mockup misrepresented as final UI.
- [ ] Existing tests/build checks run where available and results accurately reported.

---

**Source and scope:** This guide consolidates the logo, palette, typography, mascot and campaign choices made in the hati design conversation. Extended semantic colors, typography sizes, spacing details, mascot poses, asset filenames and coding instructions are proposed implementation defaults. No app repository or actual UI code was provided for inspection, so the guide is intentionally stack-agnostic. The design concepts are raster references, not verified production-ready vector assets.
