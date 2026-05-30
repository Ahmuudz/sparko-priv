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

### 3. Decide If a Cubit Is Needed
- Look at the Figma frame and ask: **does this screen have any UI state that changes?**
  - Examples that **need** a Cubit: loading indicator, toggle, tab selection, form validation, counter, expandable section.
  - Examples that **do not need** a Cubit: a fully static screen, a screen that only displays passed-in data with no interaction.
- If state is needed:
  - Scan `lib/cubits/` (or `lib/blocs/`) for an existing Cubit that already covers this screen's state. **Reuse it if it fits.**
  - If none exists, create `lib/cubits/<screen_name>_cubit.dart` with a matching `<ScreenName>State`.
  - Keep the Cubit **minimal** — only the states and fields that the Figma frame actually requires. No speculative states.
  - Provide the Cubit via `BlocProvider` at the screen level (not higher) unless the existing app already provides it higher up.
  - Use `BlocBuilder` or `BlocListener` only where the UI actually reacts to state.
- If no state is needed, use a plain `StatelessWidget` — do **not** add a Cubit "just in case".

### 4. Create Missing Widgets (Only If Needed)
- If a UI element in the Figma frame has no matching widget in `lib/widgets/`, create a new one.
- Place it in `lib/widgets/<widget_name>.dart`.
- The widget must be reusable: accept parameters, no hardcoded content.
- Name it after its visual role (e.g., `PrimaryButton`, `UserAvatarTile`, `SectionHeader`).

### 5. Build the Screen
- Create the screen file at `lib/screens/<screen_name>_screen.dart` (or the path that fits the existing app structure).
- Compose the screen using existing widgets + any newly created ones.
- Match the Figma layout **pixel-accurately**: spacing, padding, font size, font weight, color (hex), border radius, icon size.
- Use the same column/row/stack structure that the Figma layers imply.

### 6. Use App Conventions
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
| Add a Cubit when the screen has no interactive/changing state | Use `StatelessWidget` for fully static screens |
| Add extra states to a Cubit "for future use" | Only model states visible in the Figma frame |
| Create a new Cubit if one already covers this screen's state | Reuse the existing Cubit |
| Hardcode colors/fonts already in the app theme | Reference the theme |
| Add TODO comments for future work | Deliver only what is asked |

---

## Deliverables (nothing more, nothing less)

1. `lib/screens/<screen_name>_screen.dart` — the screen
2. `lib/widgets/<new_widget>.dart` — only widgets that were missing and needed
3. `lib/cubits/<screen_name>_cubit.dart` — only if the screen requires state management
4. A short summary listing:
   - Which existing widgets were reused (and from where)
   - Which new widgets were created (and why)
   - Whether a Cubit was used, reused, or skipped — and why
   - Any Figma value you could not resolve (missing asset, unclear layer) — ask before assuming

---

## Before You Start — Confirm

- [ ] I have fetched the Figma frame via the MCP server
- [ ] I have scanned `lib/widgets/` for reusable components
- [ ] I have scanned `lib/cubits/` and decided: does this screen need a Cubit or not?
- [ ] I know the exact screen name/node I am implementing
- [ ] I will not touch anything outside the scope above