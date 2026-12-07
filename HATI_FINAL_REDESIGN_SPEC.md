# hati — Final UI/UX redesign specification for Codex

**Version 2.0 · December 7, 2026**  
**Status:** Final implementation brief; design defaults proposed for implementation, subject to rendered QA.  
**Scope:** Existing shared-expense web application; mobile, tablet, laptop and desktop; light and dark appearances.  
**Audience:** Codex, developers, designers and reviewers.

## 0. Read this first — operating contract

Implement a complete visual and interaction redesign in the existing repository. Do not build a separate demo, replace the application with a static prototype, or stop after writing a plan. The desired result is a calm, highly polished, Apple-inspired financial productivity application with Hati's own identity. Preserve all existing working behavior. This document supersedes conflicting *design* defaults in `hati-rebrand-context/` and its v1 brand guide; repository instructions and functional/security constraints still take precedence. The original approved logo geometry and mascot reference remain authoritative. Proposed layout changes are not evidence that the underlying feature currently exists.

### 0.1 Non-negotiable constraints

- Keep authentication, session handling, authorization, data isolation, APIs, persistence, database schema, expense allocation, rounding, currency, recipient confirmation, receipt requirements, group membership, archives, bill lifecycle, notification preferences/read state, comments and existing permissions intact.
- Hati records expenses and external payments. It never moves money. Never suggest it holds funds, issues cards, initiates transfers or confirms a bank transaction itself. Distinguish a payment recorded by the payer from a payment confirmed by its recipient.
- Preserve existing route contracts, deep links, browser history and working interactions. Adapt the shell and presentation around them; do not assume a router or framework.
- Do not add dependencies, migrations, backend endpoints, new financial features or analytics tracking without a demonstrated need and authorization where required. No mock data in production, no invented statistics, no hard-coded screenshot names or amounts, no silent data mutation.
- Reuse approved assets, not invented substitutes. Do not expose screenshot personal data in fixtures, documentation screenshots, public assets, telemetry or production code. Use synthetic examples in tests.
- Implement actual behavior for every visible control. Hide or omit unsupported affordances. A search, filter, sort, shortcut or action proposed here may be added only if supported by existing data and permissions without changing business semantics; otherwise record the omission.
- Never overwrite unrelated user changes or existing root `AGENTS.md`. Respect repository instructions, inspect git status and avoid destructive commands.

### 0.2 Required preflight

1. Read applicable AGENTS.md files and existing project documentation. Locate package manifests, entrypoints, routing, theme, shared components, backend clients, data types, asset references, auth guards and tests.
2. Inspect every current route and supported state. Inventory navigation, billing, settlement, comments, notifications, group membership/archive, account/settings, onboarding and any additional existing screens. Map actual route names to the conceptual route map below.
3. Determine actual web stack, CSS strategy, component library, PWA behavior, existing dark/light support, icon set, font loading, design assets and browser support. No framework is assumed here.
4. Run available baseline checks and document pre-existing failures. Capture representative baseline views locally using synthetic or authorized development data; do not send or publish private screenshots.
5. Identify reusable components and duplicated styles. Establish token mapping and migration sequence before broad changes. Record existing functional invariants and test fixtures (especially settlement and cent rounding).
6. Read the asset manifest in the previous context pack and compare any existing project assets with approved references. If pack absent, continue from this written spec and retain correct existing artwork; report unavailable assets.
7. Implement in coherent stages, verify continuously, and finish with rendered checks and a concise report. Do not seek approval for every ordinary styling choice; flag actual scope conflicts or irreversible changes.

### 0.3 Definition of done

A working redesign integrated into the current application, with consistent reusable components, usable narrow/wide layouts, properly tested existing workflows, no regressions in financial semantics or permissions, both themes verified, and a transparent account of missing assets and checks. A screenshot-only recreation is insufficient.

## 1. Design intent and evidence

### 1.1 Design thesis

Apple Wallet's financial clarity + macOS's productivity-oriented layout + Hati's approachable identity. Use Apple's principles of clarity, hierarchy, direct manipulation, adaptive layouts, coherent typography and restraint. Do not imitate Apple's logos, exact proprietary icons, platform chrome or pretend this is a native Apple application. Keep Hati cross-platform and web-native. Prefer solid materials; no gradients, prominent blur, glossy glass cards or decorative animations. An optional subtle translucent navigation material may be evaluated later only if contrast, performance, fallbacks and usability are proven; solid navigation is the baseline.

Reference reading (design guidance, not a requirement to import native components): https://developer.apple.com/design/human-interface-guidelines/ and https://www.w3.org/WAI/WCAG22/quickref/ . This document supplies actionable web defaults; these links are optional reading rather than claims of live verification.

### 1.2 Observed baseline: six supplied mobile screenshots

| Screen | Observed strength | Observed problem | Redesign response |
|---|---|---|---|
| Home | Distinguishes owed, receivable and pending | Oversized green balance card; adjacent amounts crowd; outlined lists repeat; bottom nav covers content | Neutral summary with dominant informational net, separated gross amounts, actionable rows and safe-area padding |
| Groups | Clear member counts and archive section | Large unused space; isolated floating creation action; repetitive initials | Header action, clear row hierarchy, optional local search, responsive detail workspace |
| Bill details | Total, individual share, paid/unpaid breakdown and comments visible | Competing visual emphasis, heavily outlined panels, long names and amounts | Total/share/breakdown hierarchy, contextual CTA, compact comments and wrapping |
| Settle up | Explicit external payment instructions, wallet/bank vs cash, evidence, provider, reference and disabled validation | Long dense form; many provider chips; helper text separated from related controls | Conditional sections, accessible provider selector, upload preview, explicit submission and confirmation semantics |
| Group activity | Existing Bills/Balances/Activity tabs and event history | Uniform event weight, repetitive separators | Grouped chronological feed, clear action and actor, secondary timestamps |
| Notifications | Existing unread dots, read-all and settings affordances | Continuous log, weak grouping and visual differentiation | Date groups, subtle unread state, preserve deep links and controls |

These are observations from mobile screenshots, not a repository audit. No actual desktop layout, API implementation, CSS source, or complete route inventory has been inspected. Do not infer missing functionality from a screenshot. Screens also demonstrate that dark appearance already exists. Use the six images as diagnostic evidence if supplied; never ship them as assets.

## 2. Brand identity (locked direction)

- Name: `hati` in the wordmark; Hati in prose where appropriate. Filipino for sharing/dividing. Audience: friends, couples, roommates, families, students and travelers, Filipino-first.
- Promise: Make shared expenses effortless. Personality: modern, trustworthy, friendly, confident and quietly playful.
- Tagline: **Split expenses. Stay connected.** Secondary: **Share more. Stress less.** Campaign: **Good times. Fair shares.**
- Approved logo: lowercase geometric wordmark; custom split `h` with diagonal negative-space gap and two receipt-like notches, followed by upright `ati`. The originally approved navy raster is the geometry reference; green identity is the intended color treatment. Never replace the logo with typed text, a generic receipt, or an earlier rejected sporty/slashed wordmark.
- Wordmark: green on light, mint or white on dark where contrast is appropriate, white on green. Standalone custom mark for favicon and compact sidebar; preserve proportions, clear space (~quarter mark height), flat fills, no stretch, gradients or outlines. Suggested minimum digital widths: wordmark 80px, mark 24px; inspect actual legibility.
- Typography: Inter, with system-ui/-apple-system/BlinkMacSystemFont/Segoe UI/sans-serif fallback. Do not download or redistribute proprietary Apple fonts. Use existing font loader or locally licensed Inter assets; avoid external font requests if app has privacy/offline constraints.
- Mascot: approved chubby brown otter, cream muzzle and belly, small round ears, dark oval nose, closed smiling crescent eyes, two whisker strokes per cheek, joyful open mouth, thick dark-brown outlines, short rounded limbs, deep-green sling bag bearing white custom split-h with receipt notches. Preserve canonical silhouette and expression. No arbitrary redraws or unrelated mascot stock images.
- Marketing: editorial asymmetry, oversized cropped split-h motif, flat green/cream color blocks, restrained paper texture on cream marketing backgrounds only. No texture on financial UI. No fake cards, unverified store badges or app payment claims. Earlier concept boards are not literal product requirements.

### 2.1 Asset authority and availability

| Relative path under `hati-rebrand-context/` | Purpose |
|---|---|
| `assets/references/approved-wordmark-navy.png` | Approved geometry reference |
| `assets/derived/approved-wordmark-navy-600.png` | Derived square raster, not vector master |
| `assets/references/canonical-otter-campaign.png` | Canonical mascot appearance and approved campaign |
| `assets/references/palette-typography-board.png` | Palette/typography concept |
| `assets/references/refined-brand-board.png` | Supporting visual concept |
| `assets/references/alternate-campaign.png` | Supporting campaign only; not canonical character authority |
| `assets/ASSET_MANIFEST.json` | Provenance and limitations |

Existing approved in-app logo may be reused if geometry matches. Do not embed full campaign as a mascot. Production SVG masters, isolated transparent mascot poses and textured background assets were not supplied in the earlier archive. Missing assets are a deliverable gap, not a reason to invent replacements. Use plain accessible empty states until correct assets exist. Do not use initial rejected `hati_logo_600x600.png`. Suggested production paths: `assets/brand/logo/`, `assets/brand/mascot/`, `assets/brand/campaign/` (adapt to stack). This Markdown does not embed images; it references the previously delivered context pack.

## 3. Semantic design system

### 3.1 Palette: distinguish brand constants from theme roles

Brand constants: Hati Green `#0B5D4B`, Fresh Mint `#4EC19A`, Soft Mint `#E6F7F1`, Deep Ink `#0D1F1A`, White `#FFFFFF`, marketing cream `#F7F3EB` (proposed supporting tone). Neutral functional surfaces replace the earlier green-dominant dark canvas. Use green to signal brand, primary action, selection or receivables; avoid tinting every background. Color alone never conveys status.

| Semantic role | Light | Dark | Use |
|---|---|---|---|
| canvas | #F5F5F7 | #101211 | App background |
| surface | #FFFFFF | #1B1E1C | Primary grouped content |
| surface-raised | #FFFFFF | #252927 | Popovers and raised panels |
| surface-subtle | #F0F2F1 | #202422 | Nested/hover surfaces |
| text | #141816 | #F5F5F7 | Main text |
| text-muted | #626A66 | #A1ABA5 | Supporting text |
| separator | #E2E5E3 | #303632 | Decorative grouping |
| control-border | #737D77 | #78847D | Input boundaries where needed |
| accent | #0B5D4B | #4EC19A | Primary action/links |
| on-accent | #FFFFFF | #101211 | Text on accent fill |
| selected | #E6F7F1 | #203B32 | Selected nav/row |
| positive | #0B5D4B | #4EC19A | Receivable/confirmed |
| negative | #C43D3D | #FF7773 | Amount owed/error |
| pending | #936000 | #E8B65C | Awaiting action/confirmation |
| info | #235789 | #A8C8F3 | Information |
| positive-bg | #E6F7F1 | #203B32 | Status backgrounds |
| negative-bg | #FDECEA | #402725 | Status backgrounds |
| pending-bg | #FFF4D6 | #3B3020 | Status backgrounds |
| info-bg | #EAF2FA | #253344 | Status backgrounds |
| focus | #0B5D4B | #4EC19A | Visible focus |

These theme values are implementation proposals, not new approved brand colors. Verify actual foreground/background combinations including nested surfaces, hover and selected states; adjust semantic tokens if contrast fails. Do not use mint as small text on white. Financial red and destructive red may initially share hue but use separate semantic aliases so they can diverge. Owing someone is not a validation error. Confirmed/settled status is distinct from receivable balance. Dark mode should not be an inversion filter. Respect existing user appearance preference and system setting; preserve supported persistence, avoid first-paint flash, and set CSS `color-scheme` appropriately. If light mode is not present, add presentation support without changing backend preferences. Do not silently change default appearance for existing users.

### 3.2 Typography and numeric hierarchy

| Role | Size/line height (CSS px equivalent) | Weight |
|---|---|---|
| Hero financial figure | 36–40 / 44–48 | 600 |
| Page heading | 28–32 / 36–40 | 600–650 |
| Detail amount | 28–32 / 36–40 | 600 |
| Section heading | 20–22 / 26–28 | 600 |
| Card/row title | 16–18 / 22–24 | 500–600 |
| Body | 15–16 / 22–24 | 400 |
| Control | 14–16 / 20–24 | 500–600 |
| Supporting text | 13–14 / 18–20 | 400 |
| Small metadata | 12–13 / 16–18 | 400–500 |

Use rem and flexible line heights, avoid rigid fixed-height text boxes. Financial values use `font-variant-numeric: tabular-nums lining-nums`, right alignment in comparable columns, consistent decimals, locale-aware currency formatting. Never scale entire page via CSS transform. Avoid all-caps paragraphs and indiscriminate bold. Use title case only where appropriate; sentence case controls. Monetary text must not be ellipsized or split into unreadable digit fragments. At narrow widths stack amount and label, allow full-width amount, and reduce type within reasonable bounds; do not alter numeric precision to fit.

### 3.3 Spacing, shape, elevation, density

Use a 4px base: 4/8/12/16/20/24/32/40/48/64. Default content gutters 16px mobile, 24px tablet, 24–32px desktop; section gaps 24–32px; grouped row padding 12–16px. Radius: small 8px, controls 12px, cards 16–20px, sheets/dialogs 20–24px, avatars circular. Avoid applying rounded cards to every text block. Use inset separators inside a grouped surface, not nested outlines everywhere. Normal surfaces use little/no shadow; floating dialogs and popovers use one restrained elevation shadow, not glow. Primary mobile controls 44–48px minimum target; desktop controls typically 36–44px with adequate hit area, keyboard focus and spacing. On coarse pointers use larger targets. Density should follow tasks, not arbitrary compression.

### 3.4 Web token reference (adapt, do not blindly paste globally)

```css
:root {
  --brand-primary: #0B5D4B; --brand-mint: #4EC19A;
  --brand-soft: #E6F7F1; --brand-ink: #0D1F1A; --brand-white: #FFFFFF;
  --canvas: #F5F5F7; --surface: #FFFFFF; --raised: #FFFFFF; --subtle: #F0F2F1;
  --text: #141816; --muted: #626A66; --separator: #E2E5E3; --control-border: #737D77;
  --accent: #0B5D4B; --on-accent: #FFFFFF; --selected: #E6F7F1;
  --positive: #0B5D4B; --negative: #C43D3D; --pending: #936000; --info: #235789;
  --positive-bg: #E6F7F1; --negative-bg: #FDECEA; --pending-bg: #FFF4D6; --info-bg: #EAF2FA;
  --focus: #0B5D4B; --error: var(--negative); --destructive: var(--negative);
  --font: Inter, system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;
  --s1: .25rem; --s2: .5rem; --s3: .75rem; --s4: 1rem; --s5: 1.25rem;
  --s6: 1.5rem; --s8: 2rem; --s10: 2.5rem; --s12: 3rem; --s16: 4rem;
  --r-sm: .5rem; --r-control: .75rem; --r-card: 1rem; --r-panel: 1.5rem;
  --sidebar: 15rem; --rail: 4.5rem; --toolbar: 4rem; --content-max: 90rem;
  --motion-fast: 150ms; --motion-normal: 220ms; --ease-out: cubic-bezier(.2,.7,.2,1);
  color-scheme: light;
}
:root[data-theme='dark'] {
  --canvas: #101211; --surface: #1B1E1C; --raised: #252927; --subtle: #202422;
  --text: #F5F5F7; --muted: #A1ABA5; --separator: #303632; --control-border: #78847D;
  --accent: #4EC19A; --on-accent: #101211; --selected: #203B32;
  --positive: #4EC19A; --negative: #FF7773; --pending: #E8B65C; --info: #A8C8F3;
  --positive-bg: #203B32; --negative-bg: #402725; --pending-bg: #3B3020; --info-bg: #253344;
  --focus: #4EC19A; color-scheme: dark;
}
.money { font-variant-numeric: tabular-nums lining-nums; }
:focus-visible { outline: 2px solid var(--focus); outline-offset: 3px; }
@media (prefers-reduced-motion: reduce) {
  /* In actual components disable nonessential motion and smooth scrolling. */
  .decorative-motion { animation: none; transition: none; }
}
```

Use existing theme mechanism rather than introducing a parallel one. Map system mode to resolved theme using the application's appearance infrastructure. Use a contrasting focus ring on accent surfaces. Avoid global specificity conflicts. Audit hardcoded colors in icons, dialogs, menus, charts and disabled controls. Keep CSS tokens and any JS/native token mirrors synchronized.

## 4. Responsive architecture and navigation

### 4.1 Layout modes

| CSS viewport | Navigation | Content |
|---|---|---|
| 320–639px | Existing Home/Groups/Activity bottom tabs, contextual top bars | Single column; drill-down details; full-screen complex forms |
| 640–1023px | Compact rail if it fits; otherwise mobile navigation | One or two columns; detail routes or overlay |
| 1024–1439px | Sidebar or rail according to actual available width | Dashboard grid; group master-detail where space permits |
| 1440px+ | Expanded sidebar; optional detail inspector | Multi-pane workspace without excessive line length |

Breakpoints are initial design defaults, not device detection. Choose layout using actual content width, including zoom and sidebar state. Do not force three columns at 1024px if panes cannot fit. Keep primary content maximum ~1440px centered within available space, not entire viewport. Sidebar 232–256px; compact rail 64–72px; group list 260–320px; inspector 360–480px when there is room; form dialog 480–600px. At 1280px a 240px sidebar leaves 1040px before gutters; do not squeeze a group list, details and inspector into that space. Prefer one contextual panel or dedicated route. Use `minmax(0,1fr)`, `min-width:0`, container queries or existing equivalent; wrap layout instead of horizontal scroll. Avoid global `overflow:hidden` as a clipping fix.

### 4.2 Shell behavior

- Mobile root tabs maintain Home, Groups, Activity. Notifications and account/profile remain reachable from appropriate top-level controls. Preserve existing badge counts, navigation destinations and notification preferences. Keep icon plus label; selected state uses accent and shape, not color alone; add `aria-current=page` on web links.
- Desktop sidebar: approved wordmark at top, Home/Overview, Groups, Activity, Notifications if supported as a route, and profile/settings in consistent position. Group shortcuts optional if actual data and permissions support them. Collapse rail only when meaningful; expose accessible tooltip and labels when icon-only. No duplicate primary navigation on desktop.
- Top toolbar: page title/breadcrumbs, contextual actions, notification/account access as appropriate. Do not duplicate title in three places. Keep back affordance on mobile child routes and browser history working on all sizes.
- Sticky controls must reserve layout space. Apply bottom padding equal to actual tab/action height plus `env(safe-area-inset-bottom)`; avoid double-counting safe area. Top inset where applicable. Prefer dynamic viewport units with fallback and test mobile browser address bar and virtual keyboard. Content and focused inputs must remain visible when keyboard opens.
- Scroll: one main scroll container unless intentional pane layout; avoid nested competing scroll. Independent desktop group-list/content panes allowed when needed; restore selection and scroll on return. Do not trap keyboard outside a modal.
- Navigation is real links/routes where possible, not a single ephemeral selected-screen variable. Maintain refresh, back/forward, direct links, open-in-new-tab behavior for meaningful records, and existing access checks. A detail panel on wide screens must still be URL-addressable if equivalent route is available. If resized narrow, same selected record becomes full page; avoid losing unsaved form state.
- Handle dialogs: trap focus while open, restore focus on close, support Escape when safe, warn before discarding dirty form where existing behavior warrants, lock underlying scroll only during modal, avoid stacking dialogs. Side panel can be nonmodal if surrounding content remains usable; use correct semantics.

### 4.3 Wireframes (layout intent, not literal dimensions)

```text
MOBILE HOME                 DESKTOP HOME
+----------------------+    +------------+--------------------------------------+
| hati       bell user |    | hati       | Overview               contextual CTA |
| Your overview        |    | Overview * |--------------------------------------|
| Net balance          |    | Groups     | Net        You owe      You're owed  |
| +amount              |    | Activity   |--------------------------------------|
| You owe | You're owed|    | Alerts     | Needs attention       Your groups    |
| Needs attention      |    |            | rows                  rows           |
| rows                 |    | Groups...  |--------------------------------------|
| Your groups          |    |            | Recent activity (if supported)       |
| rows                 |    | Profile    |                                      |
| Home Groups Activity |    +------------+--------------------------------------+
+----------------------+

DESKTOP GROUP WORKSPACE
+------------+-----------------+----------------------------------------+
| Navigation | Groups   +      | Selected group       Members  Add bill  |
|            | Search (opt.)   | Bills | Balances | Activity             |
|            | Active groups   | Summary, tab content, contextual actions|
|            | Selected row *  | Expense list or activity feed           |
|            | Archived        | Selected bill via route/panel if fits   |
+------------+-----------------+----------------------------------------+
```

Conceptual route map (adapt existing routes, do not rename blindly): Home → attention item → bill details → settle up → submitted/awaiting confirmation → recipient confirmation. Groups → group detail → Bills/Balances/Activity → selected bill or event. Activity/Notifications → related authorized record. Profile → existing account/settings. Preserve existing routes for edit, void, invite and archive. Use not-found/permission-denied states that do not leak record existence beyond existing policy.

## 5. Screen specifications

### 5.1 Home / overview

Purpose: answer what is owed, what is receivable and what requires action, then enable navigation. Keep actual logo in shell. Page heading can be 'Your overview' on mobile, 'Overview' on desktop. Avoid a decorative hero that pushes important content down.

**Balance summary:** derive net from authoritative existing gross balance data only if both amounts share scope, currency and settlement semantics. Net = total receivable − total owed; do not use floating-point arithmetic if existing money helpers use integer minor units/decimal. Label 'Net balance' and explain it is informational, not available cash. Preserve gross totals, including negative/zero states. If gross figures include inconsistent statuses or currency, omit net until semantics can be verified rather than invent conversion. Layout: primary figure on neutral surface; secondary two amounts below or separate desktop cards. At 320px stack gross amounts if necessary. Show explicit labels and signed net; no new financial calculation backend.

**Needs your attention:** show existing obligations and pending confirmations with distinct labels/icons. Preserve exact recipient and group context where available. Avoid auto-sorting by inferred severity unless current business rules support it; use existing priority/order or stable ordering. Row: semantic icon, bill title, group + counterparty/status, exact amount, affordance. Click opens correct authorized bill, not a common hardcoded demo. Use counts only if computed correctly. If there are no attention items, display calm concise empty state (optional canonical mascot if available). Do not hide historical or disputed data due to color or filter.

**Your groups:** preview relevant existing groups and balance states, member count if available, consistent icon/avatar treatment, 'See all' when useful. Do not mislabel unknown balance as settled. Maintain archive rules and avoid duplicating archived groups unexpectedly. Desktop place alongside attention if space permits. Recent activity preview only if actual accessible feed exists; limit rows and provide route to full feed. Add bill shortcut only if existing group-selection flow and permissions are supported; otherwise place within group context. No decorative charts, invented spending trends, budgets or cash balances.

**States:** loading skeleton matches actual layout; no flash of zero or fake balances. Error preserves any valid stale data with explicit freshness indication where existing cache semantics permit; retry accessible. Partial failures do not collapse unrelated sections. Zero, negative and positive totals, many groups, long names, large amounts, and empty account tested.

### 5.2 Groups index and group workspace

Header: 'Groups' with visible New group action using existing flow. Mobile integrate into header or stable bottom action if header cannot fit; never leave a detached button overlapping navigation. Desktop put action next to list heading. Existing archived count/expand state retained. Active count based on real active groups. Group row shows accessible group identity (existing image or initials), name, count, member avatars where available, and optional existing net group balance with explicit meaning. Avatar overflow uses `+N` based on actual members. Do not require new group covers or upload feature. Optional search is local to loaded groups only if complete collection; otherwise use existing server search or omit. Clearly label empty search result vs no groups. Preserve grouping/order and archive permissions.

Desktop selection: master-detail layout when list and content can fit; selected group highlighted with text and surface, URL/history updated by existing navigation. If no group selected, show meaningful choose-group state; no arbitrary first selection unless existing behavior requires it. On mobile push full group detail. Archive expand/collapse via real button with accessible expanded state; archived group actions follow original policy. Long group titles wrap or truncate only noncritical display with accessible full name. Show avatar fallbacks for missing/broken images.

Group details header: group name, accurate member count and role (if known), member access/invite and overflow actions according to permissions. Preserve Bills, Balances and Activity tabs; use existing tab semantics/route behavior. On desktop tabs align to content, not whole window. Primary Add bill CTA is visible for allowed users; mobile reserve bottom space if sticky. Bills tab: preserve current filters, chronology, bill statuses, totals, edit/void affordances; show description, payer/date, group total vs personal share unambiguously. Voided items remain distinguishable if currently visible. Balances tab: retain exact per-member/aggregate calculations and settlement permissions, no new simplification/debt netting algorithm. Activity tab: section 5.5. Member management, invitation, role changes, archive and restore: preserve existing confirmation and permission flow; style with common form/dialog/list components. Never turn an archived group into an editable one by UI-only changes.

### 5.3 Bill detail and comments

Top contextual bar: back to originating group/list if possible, bill title, overflow menu for existing permitted actions. Main financial block: expense total (dominant), payer name and date (secondary), bill/group context, optional category or existing metadata. Distinguish total expense from your share. Personal share card: 'You owe [name]' when applicable, exact amount, status label, relevant primary action 'Settle up'. For payer/recipient view, use actual state and allowed confirmation actions; do not show payer-only action to other roles. For pending/confirmed/voided bills, show accurate current state, not generic unpaid. No accidental double-submit or stale status.

Split breakdown: consistent list/table with member identity, status and exact share; right-align amount; keep status text visible. Preserve cent allocation and any existing split method, exclusions, unequal shares and partial-payment behavior if supported. Do not round each person's amount independently. At narrow widths move status below name and allow amount on separate line for large values. Desktop can show details and comments as complementary columns if readable, or single centered flow; do not hide comments behind an inspector solely to save space.

Comments: chronological order according to current app; avatar, actor, timestamp, actual message; preserve multiline/user-generated text safely (no unsafe HTML), current edit/delete/overflow permissions, loading and submission errors. Composer: visible label or accessible name, enabled only according to current validation; preserve draft on failure; prevent duplicate submissions; Enter behavior follows existing multiline policy; keyboard access and focus. No fabricated messages. Preserve scroll context when returning from settle or comment navigation.

### 5.4 Settle up (highest-risk workflow)

Goal: make recording an external payment easy while keeping all evidence, method and confirmation requirements. Existing screenshots show wallet/bank and cash modes, payment details possibly unavailable, receipt upload, provider choices, optional reference number, disabled submission until receipt attached in displayed wallet/bank flow, and recipient confirmation. Inspect actual rules before altering any UI. Do not infer cash requirements from wallet screenshots.

Preferred composition (not mandatory multi-page wizard):
1. Review: payee, exact amount, associated bill/group, current payment status. If amount editable in existing flow, preserve bounds and precision; otherwise read-only.
2. Method: accessible two-option segmented radio group or equivalent, Wallet or bank / Cash. Existing selection, conditional fields and state preservation. Show recipient payment details if authorized/available; if absent, clear neutral information block. Never generate QR or payment details.
3. Payment evidence: display existing required fields based on method. Wallet/bank screenshot upload requirements remain enforced. Replace ten provider chips with accessible select/listbox (native select preferred if adequate); preserve exact provider values: GCash, Maya, GoTyme, ShopeePay, GrabPay, Coins.ph, PalawanPay, MariBank, Bank transfer, Other as observed, but read actual supported enum and validation. Do not change underlying provider identifiers. Optional reference field with visible label and helper. If Other already requires text, preserve that behavior. No new fields unless required by existing logic.
4. Submit record: primary 'I've paid' or 'Record payment' if consistent with existing terminology. Explain 'Hati never moves money. Pay outside the app, then record it here for [recipient] to confirm.' On success report 'Payment recorded. Awaiting confirmation.' only when actually returned by backend. Do not say 'Paid successfully' if confirmation pending. Show recipient-confirmed status only after authoritative response.

Receipt upload: preserve allowed types, size limits, requiredness, security checks and storage privacy; show file name/preview, replace/remove controls and upload progress if supported; clearly associate errors and required evidence; keep validated attachment during recoverable failures. On desktop drag-and-drop can supplement real file input if existing upload implementation supports it. Always offer keyboard-accessible browse/upload. Never expose private receipt URLs or logs. No arbitrary new image compression that could harm evidence legibility. Pending upload blocks submission if required by existing logic. On switching methods, do not submit hidden irrelevant fields; preserve draft appropriately, obey existing data model.

Validation and submission: use same client/server rules, show field-level errors and actionable disabled reason near CTA; consider accessible invalid submission behavior only if compatible with current logic. Disable during in-flight submission, preserve idempotency/retry behavior, prevent double payment records, retain input on error, handle expired sessions and stale bill states via existing mechanisms. No new payment-provider SDKs or deep links. Confirmation UI is not a payment processor. Test both methods, missing details, missing/invalid receipt, network failure, success awaiting confirmation, recipient confirmation and any currently supported rejection/cancellation/partial settlement cases.

Layout: mobile full-screen page or existing sheet with accessible scroll and keyboard behavior; sticky CTA only if it never obscures fields and helper text. Desktop focused form centered 480–600px or contextual panel if space allows, with bill context preserved. Do not render a cramped mobile-width screenshot inside a large desktop frame. Avoid unnecessary additional clicks; conditional sections reduce cognitive load better than a forced wizard for short forms.

### 5.5 Activity (group and global)

Group chronological events into Today, Yesterday, earlier calendar dates based on existing locale/timezone formatting. Preserve source order, timestamps, pagination and access policy; no arbitrary reordering. Use actor/action emphasis, quiet metadata, contextual icons for bill creation/void, member join, comment, settlement event etc. Show meaningful text and exact existing data. Clickable only if related authorized record exists and route supports it; otherwise informational. Handle deleted/voided related records gracefully. Avoid giant cards for each event; use grouped lists with subtle separators and consistent icon size. Global feed retains existing scope and filters. Loading, empty, error and pagination states must remain usable. No live-update claims unless app supports them.

### 5.6 Notifications

Preserve unread count, read/unread semantics, mark-all-read and existing preference/settings affordance. Group by date; subtle selected/unread surface, readable title, context, timestamp and visible unread indicator with accessible text. Distinguish actionable obligations and informational joins/comments without changing business priority. Optional All/Unread filter only on complete data or existing server support; never imply exhaustive unread results if partial fetch. Use exact existing links to bill/group/record with permissions. Desktop may use a popover/side panel for preview plus a link to full list; if no suitable preview architecture, retain full route. Opening a notification must not accidentally mark all as read; preserve existing action semantics. Handle stale/deleted targets, empty/unread-zero, pagination, permission errors and long messages. Do not expose notification contents on public pages.

### 5.7 Remaining screens (inventory-driven)

Apply same design language to all existing routes, even not in screenshots: auth/login/register/reset, onboarding, create/edit group, invite/member management, create/edit expense and split editor, balances, receipts, account/profile, preferences, notification settings, archived detail, error/not-found, any supported dialogs. Use actual fields and rules. Auth: centered readable form (~400–440px), correct logo, optional approved mascot on welcome only, password visibility/accessibility, no fake marketing side panels. Expense editor: title, total, payer, split method and participants organized by task; preserve calculations and validation; show running sum/remaining only if available from existing logic, with cent precision. Settings: grouped lists and clear labels; preserve actual appearance and account controls; destructive actions separate with existing confirmation. Do not implement unsupported screens from this list.

## 6. Shared component architecture and interaction contracts

Use existing component naming/technology; these names describe responsibilities, not mandatory filenames. Do not introduce a second UI library solely for this redesign.

| Component | Required contract / variants |
|---|---|
| AppShell | Authenticated layout, mobile tabs, adaptive sidebar, toolbar, main region, route-aware active state, responsive pane behavior |
| PageHeader | Title, optional subtitle, breadcrumbs/back, contextual primary action and overflow; responsive wrap |
| Surface / Section | Neutral background, optional separators, consistent padding; no excessive nested cards |
| FinancialSummary / Money | Actual source values; exact formatter; positive/negative/zero; large-value layout; labels separate from amounts |
| GroupRow / GroupAvatar | Name, count, optional authorized balance, avatar stack, archive state, selected/focus/hover |
| ExpenseRow / AttentionRow | Context, payer or recipient, status, exact monetary value, route/action |
| StatusLabel | Text plus contextual symbol; separate semantics for owed, receivable, pending, confirmed, voided, error, archived |
| Avatar / AvatarStack | Existing image, initials fallback, stable size, accessible member summary, no broken image artifacts |
| Button / IconButton | Primary, secondary, tertiary, destructive; idle, hover, focus, pressed, disabled, busy; accessible name |
| Field / Select / RadioGroup | Visible label, helper, required and optional indicators, error association, disabled/readonly semantics |
| SegmentedControl / Tabs | Distinguish mutually exclusive value from page/tab navigation; semantic native controls or ARIA pattern, keyboard behavior |
| FileUpload | File input, preview, replace/remove, progress/error, existing evidence requirements |
| Dialog / Sheet / Popover / Inspector | Appropriate modal/nonmodal semantics, focus, dismissal, scroll and responsive placement |
| ActivityRow / NotificationRow | Actor/event/date, read state, authorized destination, unavailable target handling |
| CommentComposer | Existing validation, draft, submission state and keyboard behavior |
| EmptyState / ErrorState / Skeleton | Honest state, contextual next action, appropriate status announcement, optional approved mascot |
| Toast / InlineFeedback | Concise nonblocking status or error; actionable persistent errors remain inline; no fake success |

### 6.1 Buttons and hierarchy

One dominant action per local decision context. Primary filled accent with on-accent text; secondary neutral surface with border only when needed; tertiary text/quiet icon; destructive text or fill in confirmation context. Avoid green fill on multiple competing buttons. Primary height 44–48px mobile, padding 12–16px; icon-only button hit region at least 44px on touch. Show busy state without layout shift; do not replace accessible label with unlabeled spinner. Disable according to actual state and explain why when important. Destructive void/archive/delete actions require original policy and confirmations; do not add irreversible shortcuts.

### 6.2 Lists and cards

Use grouped list containers where grouping matters (e.g. split breakdown). Avoid thick outer borders and full-width lines between every section. Row layout: fixed icon/avatar column, flexible text `min-width:0`, content-aware amount and optional affordance. At compact widths allow amount/status to move beneath identity. Do not nest buttons inside links or clickable rows; separate actions with accessible targets. Use semantic list/table markup. On desktop table-style lists can align columns when content warrants; use responsive stacked rows instead of forcing horizontal overflow for routine lists. A genuinely wide data table may scroll in its own labeled region when necessary.

### 6.3 Forms and menus

Use native HTML semantics where possible, visible labels above fields or equivalent accessible floating label, explicit optional fields, correct autocomplete/inputmode, and inline errors with `aria-describedby`/`aria-invalid`. Preserve actual locale and decimal input handling; do not change money precision via HTML number inputs. Avoid placeholder-only labels and long chips for mutually exclusive providers. Use semantic fieldsets for related choices. Menu actions must reflect permissions and current record state; destructive items separated. Do not close a form or clear a draft on recoverable server error. For small screens use scrollable sheet/page, not clipped fixed-height popup. Popovers must reposition within viewport and close predictably.

### 6.4 Iconography

Retain existing consistent icon set or use Lucide only if compatible with repository. Outline icons, roughly 1.75–2px strokes at 24px, consistent optical size 20–24px; contextual 16–18px for compact rows. Use filled variants only for active nav if available and visually consistent. Do not mix emoji, 3D glyphs and unrelated stroke styles for functional icons. Accessible text label for icon-only controls; decorative SVGs hidden from assistive tech. Do not use Apple's proprietary symbols without appropriate permission.

### 6.5 Motion and tactile feedback

- Standard hover/focus/press state: 100–150ms; panel/menu appearance: 180–220ms; route transition up to 250ms if beneficial. Use easing that settles gently; no bouncy finance UI, no animated counters that obscure actual amounts.
- Prefer opacity and transform where appropriate; avoid animating dimensions of long lists. Keep layout stable. Never delay navigation or confirmation for decorative animation.
- Hover styling only when hover capability exists; no hover-only essential controls. Press feedback subtle, no aggressive scaling. Reduced-motion users get immediate changes or minimal fade; do not rely on motion for meaning.
- Loading skeleton matches final layout; no infinite decorative loops in normal UI. Respect slow networks and avoid blocking entire page for unrelated fetches.

### 6.6 State model for each data-driven view

Explicitly account for loading, initial empty, populated, refreshing, partial error, full error, permission denied, not found, stale/deleted/voided record, offline if supported. Do not present an empty list as successful load when fetch failed. Render stable layout during refresh where existing data layer permits; never show fake zero values. Use accessible `aria-busy` and live announcements selectively, not on every changing amount. Keep errors actionable and preserve context. Success only after authoritative completion; pending confirmation remains pending. Reuse existing caching and retries; do not duplicate fetching or introduce data races when mounting desktop panes.

## 7. Financial UX, localization and terminology

- PHP / Philippine peso format when actual currency is PHP; use existing currency utility or `Intl.NumberFormat('en-PH', {style:'currency',currency:'PHP'})` at presentation boundary if compatible. Preserve numeric storage and rounding. For other supported currencies, retain real currency and locale; never sum mixed currencies without existing validated conversion logic.
- Distinguish total expense, individual share, amount paid, receivable, payable, and net. Never conflate group total with personal obligation. Show sign and text; avoid implying that net is cash available or a bank account. Use em dash or explicit unavailable state for unknown values rather than zero. Show two decimal places for PHP where actual precision is cents; preserve existing business precision for other cases.
- Respect existing date/timezone policy; group dates consistently with displayed times. Relative time should not lose access to full date/time (e.g. tooltip or accessible label on desktop). Do not hardcode December 2026 or screenshot values.
- Use actual user names, safe text rendering, and locale-aware comparisons where applicable. Long names can wrap; do not truncate recipient identity in a settlement review. Use friendly concise language, no guilt or shaming for debt.

| Context | Preferred copy (adapt to actual state) |
|---|---|
| Owed by user | You owe |
| Receivable | You're owed / Owed to you |
| Existing bill creation | Add bill (maintain current product vocabulary) |
| Payment record | Settle up / I've paid / Record payment |
| Pending external payment record | Awaiting confirmation |
| Recipient confirmed | Payment confirmed |
| Missing recipient details | Payment details unavailable |
| Missing receipt | Attach your receipt to continue. |
| All obligations resolved | All settled! |
| No groups | Create a group to start sharing expenses. |
| No activity | Nothing to show yet. |
| Error | We couldn't load this. Try again. (only offer retry if supported) |

Preserve user-generated bill titles and comments verbatim; do not rewrite them for brand tone. Avoid jargon, overfriendly jokes in financial errors, and unsupported claims such as 'Transfer complete'.

## 8. Mascot and emotional design

Use approved canonical otter sparingly: onboarding/welcome, no groups, empty bills, all settled, no notifications, optional successful expense creation and calm error/offline illustration when matching artwork exists. Never insert mascot in dense bill rows, settlement evidence form, permission dialogs or sensitive financial amounts. Do not use celebratory art before recipient confirmation when confirmation is required; payment-recorded feedback should communicate the pending state accurately. Mascot can be ~96–160px in compact empty states, ~180–240px in onboarding, adapted to available space; actual asset proportions preserved. Decorative image uses empty alt; meaningful illustration has concise accessible text without duplicating nearby copy. Provide text-only fallback without layout collapse. Do not use emojis or a newly drawn otter as official replacement. Brand pattern/texture belongs to marketing, not functional app background.

## 9. Accessibility, performance and security

### 9.1 Accessibility targets

Target WCAG 2.2 AA for applicable web content. Contrast: at least 4.5:1 for normal text, 3:1 for large text (per WCAG definition) and relevant non-text control/state indicators. Decorative separators may be quieter; control boundary/focus must be distinguishable. Use explicit labels in addition to color. Verify both themes and all variants rather than assume palette meets all combinations. Use landmarks (`header`, `nav`, `main`, etc.), one meaningful page H1, logical heading nesting, skip link for desktop shell, labeled inputs, semantic tables/list semantics and visible focus. Keyboard Tab/Shift+Tab, Enter/Space, Escape and arrow navigation where standard pattern applies; never trap focus except active modal. Ensure focused content isn't hidden under sticky chrome. Screen reader announcements for validation, submission outcomes and updated counts where appropriate; avoid noisy repeated alerts. Touch targets prefer 44×44 CSS px, larger when needed; this is a design target stricter than the basic WCAG minimum. Support 200% text enlargement and reflow at 320 CSS px (including 400% browser zoom on appropriate baseline); no clipping or critical data loss. Test reduced motion, forced colors/high contrast where supported, and native browser controls.

### 9.2 Performance and privacy

Reuse existing data caching and fetching. Avoid repeated API calls on resizing or mounting panes, overfetching all group details, unnecessary new dependencies and large image assets. Lazy-load offscreen noncritical artwork; optimize licensed fonts with existing loading strategy and stable fallback; use dimensions/aspect-ratio to avoid layout shift. Avoid pervasive backdrop-filter, heavy shadow layers, animation loops and huge raster campaign files in app bundles. Preserve service worker/offline/cache behavior where existing. Do not promise offline settlement if unsupported. Use actual build profiling if available; report measurements rather than inventing benchmark results. No new analytics, third-party embeds, secrets, private screenshot data, receipt URLs or sensitive logs. Do not weaken server authorization or trust client-side visibility as security. Escape user-generated content; retain existing upload validation and storage policies. Maintain auth/session and redirect handling. Do not change financial mutations to optimistic success without existing rollback and semantics.

## 10. Implementation plan and code organization

Deliver in stages within existing stack. Complete each stage and check regressions before proceeding; do not leave two contradictory theme systems active. Suggested responsibilities, not prescribed directory structure:

```text
existing app/
  theme/              semantic light/dark tokens, typography, spacing
  components/ui/      reusable controls, surfaces, state components
  components/layout/  shell, mobile nav, sidebar, pane layout, toolbar
  components/domain/  financial summary, group/expense/status rows, receipt UI
  existing routes/    presentation integration, existing data and actions
  assets/brand/       approved production logo/mascot where available
  existing tests/     unit, component, integration, end-to-end, visual checks
```

| Phase | Work | Exit criteria |
|---|---|---|
| 0 | Audit current repository, baseline tests, route inventory, existing tokens/assets | Actual implementation map and invariant list; preexisting issues recorded |
| 1 | Semantic tokens, Inter, dark/light, core controls, accessibility primitives | Shared theme working; no duplicate token source; basic control states checked |
| 2 | Adaptive shell, toolbar, sidebar, mobile bottom nav, route/pane behavior | No content clipping, browser history and direct routes work, active nav correct |
| 3 | Home and groups | Financial hierarchy, actual data, archive and master-detail behavior verified |
| 4 | Group tabs, bill, split, comments and settlement | Existing payment requirements and permissions preserved; end-to-end checks |
| 5 | Activity, notifications and remaining routes | Consistent chronological hierarchy, unread actions, all existing settings/forms themed |
| 6 | Empty/error/loading, mascot assets if available, motion and density refinement | No placeholders misrepresented, usable states and reduced motion |
| 7 | Full regression, accessibility, responsive and visual QA | Test evidence, screenshots if appropriate, deviations and remaining issues documented |

Do not rename routes wholesale, replace state library, refactor unrelated backend, or rewrite application just for design. Use minimal focused diffs. Add tests for new UI behavior where infrastructure exists. If a new dependency is essential, justify it and verify licensing, bundle cost, accessibility and compatibility; do not introduce it casually. Preserve build configuration and environment secrets. Do not deploy, publish, or commit unless instructed. If tests fail for environment reasons, document exact command and error; do not claim success.

### 10.1 Responsive implementation sketch (illustrative CSS)

```css
/* Adapt to current selectors and existing header/footer ownership. */
.app-shell { min-height: 100vh; min-height: 100dvh; background: var(--canvas); color: var(--text); }
.main-region, .content-pane, .group-pane { min-width: 0; }
.main-content { width: 100%; max-width: var(--content-max); margin-inline: auto; padding: var(--s4); }
.dashboard-grid { display: grid; grid-template-columns: minmax(0,1fr); gap: var(--s6); }
/* Set this variable to actual rendered nav height excluding inset. */
.mobile-main { padding-bottom: calc(var(--mobile-nav-height, 64px) + env(safe-area-inset-bottom, 0px) + var(--s4)); }
@media (min-width: 640px) {
  .main-content { padding: var(--s6); }
}
@media (min-width: 1024px) {
  .app-shell { display: grid; grid-template-columns: var(--sidebar) minmax(0,1fr); }
  .desktop-main { padding-bottom: var(--s6); }
  .main-content { padding: var(--s8); }
}
/* Prefer container queries or equivalent measured layout for internal panes. */
.dashboard-container { container-type: inline-size; }
@container (min-width: 780px) {
  .dashboard-grid { grid-template-columns: minmax(0,1.5fr) minmax(0,1fr); }
}
```

This sketch is not drop-in CSS; handle rail modes, older browser fallback, actual safe area and current shell DOM. Do not hide mobile controls without exposing desktop equivalent; avoid duplicate focusable navigation when both rendered. Verify fixed/sticky containment, z-index and scroll restoration in actual browser. Use CSS responsive behavior over JS viewport checks where feasible; if JS needed, handle resize, SSR/hydration and initial layout without flicker.

## 11. Verification matrix and acceptance criteria

Run actual available lint/typecheck/build/unit/integration/E2E commands from repository documentation. Use existing browser/visual tooling when present. Review rendered views, not only source. If browser access unavailable, state visual QA not performed. Never fabricate screenshots or test results. Use authorized local test accounts and synthetic data; do not send actual payments or mutate production data.

### 11.1 Device and appearance matrix

| Width (CSS px) | Expected checks |
|---|---|
| 320 | No horizontal overflow; large amounts, names, upload and nav usable |
| 390 | Typical mobile portrait; safe area, focus, sticky controls, keyboard |
| 640 / 768 | Transition to rail or mobile fallback; tablet portrait/landscape |
| 1024 | Small laptop / tablet landscape; sidebar and content not cramped |
| 1280 | Common laptop, dashboard grid, group detail; no forced third pane |
| 1440 | Expanded workspace, contextual panel if room, balanced content widths |
| 1920 | Max-width and sensible gutters; no stretched forms or sparse oversized cards |

Test both light and dark independently, system preference behavior, dynamic resizing with selected bill/group and unsaved form, browser zoom, keyboard-only, reduced motion, coarse pointer/touch, real mobile browser where possible. Include current supported Chromium/WebKit/Firefox environments as available. Check short laptop heights (e.g. 768px) and long scrolling forms, not just widths. Record exact widths and test environment.

### 11.2 Functional regression matrix

| Area | Required cases (where supported) |
|---|---|
| Auth and authorization | Login/logout/session expiry, protected deep links, correct permissions, no private data leakage |
| Navigation | Mobile tabs, desktop sidebar, direct URL/refresh/back/forward, notification deep link, resize without losing context |
| Groups | Create, select, invite/member management, archive/restore, empty list, long names, counts, role restrictions |
| Expenses | Create/edit/void, split methods, payer selection, participant shares, cent rounding, comments, permissions |
| Balances | Zero/positive/negative, large values, exact existing scope and totals, no sign inversion, unknown vs zero |
| Settlement | Both cash and wallet/bank, existing field/receipt rules, unavailable payment details, provider enum, reference, invalid upload, failure/retry, duplicate submit prevention, pending vs recipient-confirmed |
| Notifications/activity | Read state/count, mark all read, existing preferences, related record, deleted/voided target, empty/error/pagination |
| Appearance/accessibility | Theme persistence, contrast, focus, keyboard, screen reader labels, reduced motion, zoom, high contrast |
| Network/state | Loading, refresh, no data, partial failure, offline if supported, permission denied, recovery, no false success |

Money tests should verify existing authoritative results before/after; synthetic example total ₱10,000 split among three may allocate ₱3,333.33, ₱3,333.33, ₱3,333.34 depending on existing remainder policy. Assert total remains ₱10,000 and exact preexisting remainder assignment is preserved, not that Codex should assign remainder to a particular participant. For a synthetic net calculation using same-scope gross values ₱5,320.00 receivable minus ₱3,398.59 payable, displayed net +₱1,921.41; check zero and negative cases and use existing money arithmetic. Do not hardcode these in app components.

### 11.3 Final acceptance checklist

- [ ] Actual existing app implemented, not standalone mockup or demo.
- [ ] Approved split-h logo shape retained; correct flat variants; no rejected logo or typed substitute.
- [ ] Canonical otter used only if suitable approved asset exists; missing assets clearly reported.
- [ ] Neutral light and dark surfaces, green intentional, no gradients or excessive glass/texture.
- [ ] Inter/fallback, consistent hierarchy, tabular monetary figures, readable labels and exact currency.
- [ ] Shared components and tokens used consistently across *all existing routes*, including dialogs/errors/empty/loading.
- [ ] Home balance/attention hierarchy clear; net informational and derived only from compatible data.
- [ ] Group list, archive, selected state and desktop workspace usable; no wasted forced layout.
- [ ] Bill total/personal share/member breakdown distinct; comments and permitted actions intact.
- [ ] Settlement retains real evidence, provider, cash/wallet, confirmation and validation semantics.
- [ ] Hati never presented as a bank/wallet or money mover; no fake transactions or success.
- [ ] Activity and notifications readable, existing read states/preferences/counts and deep links intact.
- [ ] Mobile, tablet, laptop, desktop layouts adapt rather than stretch; no horizontal overflow at 320px.
- [ ] No sticky navigation/action obscures content or focused fields; safe areas and keyboard behavior checked.
- [ ] URL routing, refresh, back/forward, selected record, drafts and scroll behavior verified.
- [ ] Keyboard, focus, screen reader semantics, contrast, reduced motion and zoom verified as available.
- [ ] Long names, large amounts, missing images, empty states, loading and server failures handled.
- [ ] Existing data contracts, money calculations, authorization, storage and all supported functionality preserved.
- [ ] No unnecessary dependencies, sensitive fixtures, hardcoded example data or unrelated code changes.
- [ ] Available baseline and final checks executed; exact commands/results and unresolved failures recorded.
- [ ] Rendered review performed where possible; deviations, omitted enhancements and missing assets documented.

## 12. Required final implementation report from Codex

When finished, provide:
1. Brief summary of implemented redesign and actual architecture discovered.
2. Changed files/components grouped by purpose, noting shared tokens and responsive shell.
3. Route coverage and any existing features intentionally not altered.
4. Verification table: command/test, result (pass/fail/not run), environment, relevant output or reason. Distinguish pre-existing failures from regressions.
5. Responsive/appearance review: actual widths, themes, browsers, accessibility checks and screenshots if available and safe to share.
6. Confirmation of preserved business invariants, especially receipt/settlement and monetary rounding, backed by tests or explicitly marked unverified.
7. Deviations from this spec, rationale, unresolved bugs, blocked checks, missing approved production assets and suggested next actions. Do not silently claim completeness.

## 13. Copy-paste starting instruction

> Implement the Hati redesign in this existing repository using `HATI_FINAL_REDESIGN_SPEC.md` as the final visual and interaction specification. Read applicable repository instructions and the existing `hati-rebrand-context/` assets/manifest if present. Audit current routes, theme, data, permissions and tests first. Then implement shared design tokens and components, the responsive shell, all current screens and workflows, and state/accessibility polish. Preserve all existing financial, authentication, API, database, notification, group, comment, evidence and recipient-confirmation logic. Hati records external payments; it never moves money. Do not build a separate mockup, introduce fake data or invent features. Use the approved logo and canonical otter only when valid assets are available. Verify actual rendered mobile/tablet/laptop/desktop layouts and both themes, run available checks and report results, deviations and asset gaps. Continue through implementation rather than stopping at a plan.

---

**Source and limitations:** Consolidates the previously generated Hati brand guide and context archive, the six supplied screenshots and the subsequent UI/UX review. The approved logo and mascot geometry, brand palette and preference for minimal, non-gradient design are carried forward. Neutral theme tokens, responsive breakpoints, component dimensions, motion timings, information hierarchy and proposed enhancements are implementation recommendations, not measurements of existing source code or claims that every feature is supported. The repository has not been inspected and no application code or production assets have been modified by this document. Use actual repository constraints and verify the proposed design in rendered UI.
