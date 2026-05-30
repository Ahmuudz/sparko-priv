# Copilot Agent Prompt — Figma to Flutter Screen

---

## Your Task

Implement **exactly one screen** from the Figma design using the Figma MCP server.
Do **not** add anything that is not visible in the Figma frame.
Do **not** create extra files, extra widgets, extra logic, or extra tasks beyond what is listed here.

---

## Step-by-Step Instructions

### 1. Read the Figma Frame
- Use the Figma MCP server to fetch the target frame/screen by name or node ID.
- Read every layer: its type, dimensions, spacing, colors, text styles, and assets.
- Do not guess or infer anything — pull exact values from Figma.

### 2. Scan the Existing Codebase First
- Before writing any code, search the `lib/widgets/` directory for existing reusable components.
- If a widget already matches what the Figma layer needs (same shape, role, or pattern), **use it as-is**.
- Do **not** duplicate an existing widget. Do **not** modify an existing widget unless it is clearly broken.

### 3. Create Missing Widgets (Only If Needed)
- If a UI element in the Figma frame has no matching widget in `lib/widgets/`, create a new one.
- Place it in `lib/widgets/<widget_name>.dart`.
- The widget must be reusable: accept parameters, no hardcoded content.
- Name it after its visual role (e.g., `PrimaryButton`, `UserAvatarTile`, `SectionHeader`).

### 4. Build the Screen
- Create the screen file at `lib/screens/<screen_name>_screen.dart` (or the path that fits the existing app structure).
- Compose the screen using existing widgets + any newly created ones.
- Match the Figma layout **pixel-accurately**: spacing, padding, font size, font weight, color (hex), border radius, icon size.
- Use the same column/row/stack structure that the Figma layers imply.

### 5. Use App Conventions
- Follow the existing theme (`ThemeData`, color scheme, text styles) — do not hardcode colors or fonts that are already in the theme.
- Use the existing navigation pattern for any buttons/links visible in the Figma frame.
- Do not add navigation, state management, or API calls that are **not shown in the Figma frame**.

---

## Strict Boundaries — Do Not Cross These

| ❌ Do NOT do this | ✅ Do this instead |
|---|---|
| Add screens or widgets not in the Figma frame | Only implement what is visible in the frame |
| Add placeholder/dummy sections "for completeness" | Leave areas empty if Figma shows them empty |
| Refactor or rename existing files | Only touch files directly needed for this screen |
| Add animations or transitions not in Figma | Static layout only unless Figma specifies motion |
| Create a new widget if one already exists for that element | Reuse the existing widget |
| Hardcode colors/fonts already in the app theme | Reference the theme |
| Add TODO comments for future work | Deliver only what is asked |

---

## Deliverables (nothing more, nothing less)

1. `lib/screens/<screen_name>_screen.dart` — the screen
2. `lib/widgets/<new_widget>.dart` — only widgets that were missing and needed
3. A short summary listing:
   - Which existing widgets were reused (and from where)
   - Which new widgets were created (and why)
   - Any Figma value you could not resolve (missing asset, unclear layer) — ask before assuming

---

## Before You Start — Confirm

- [ ] I have fetched the Figma frame via the MCP server
- [ ] I have scanned `lib/widgets/` for reusable components
- [ ] I know the exact screen name/node I am implementing
- [ ] I will not touch anything outside the scope above