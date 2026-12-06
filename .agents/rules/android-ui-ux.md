# Android UI, Responsiveness & UX

- **Overflow Prevention**: Use `SafeArea`, `Expanded` / `Flexible`, and scrollable widgets (`ListView`, `SingleChildScrollView`) so layouts remain safe across Android phone and tablet screen sizes and when the soft keyboard opens.
- **POS Responsive Breakpoints**: Design cashier screens so they adapt cleanly between **phone portrait** (catalog + bottom cart sheet/bar) and **tablet landscape** (split-pane catalog left + live cart right).
- **Theming**: Use `Theme.of(context)`, `ColorScheme`, and `TextTheme` (Material 3) with `AppColors.brandPrimary` (`#FF7F00`) instead of hardcoding colors or text styles repeatedly.
- **Async UI States**: Every async flow must explicitly handle **loading**, **empty**, and **error** states.
- **POS Ergonomics**: Ensure a minimum touch target size of `48x48` dp (prefer `52–56` dp for high-frequency cashier tap targets like menu tiles, quantity steppers, and pay buttons), configure `TextInputAction` on forms, and handle Android back navigation properly.

## Bento Grid Design System
- **Consistent Tokens**: Centralize Bento grid spacing/gaps, card border radii, and internal padding in `lib/core/theme/` (`BentoTokens`: `cardRadius = 20.0`, `gridGap = 12.0`, `cardPadding = 16.0`) instead of using magic numbers per screen.
- **Clean Canvas & Surface Layering**: Use `ColorScheme.surface` as the page background, and default `BentoCard` to `BentoCardVariant.tonal` (`surfaceContainerLow` with subtle `outlineVariant` border) so Bento tiles stay crisp without heavy drop shadows.
- **Shape & Radius Hierarchy**:
  - **Cards & Sheets (`BentoCard`)**: `20` dp (`BentoTokens.cardRadius`).
  - **Form Inputs (`HTextField`, `HPasswordField`, `HCombobox`, `HDateField`)**: Scaled soft-rounded radius (`8` dp `small`, `10` dp `medium`, `12` dp `large`) so inputs stay crisp inside forms and Bento cards.
  - **Buttons & Micro-Elements (`HButton`, `HChip`, `HBadge`, sync status pill)**: `999` dp pill.
- **Semantic POS Palette**: Primary Vibrant Orange `#FF7F00` (soft tint `#FFF3E6`), Paid / Synced Emerald `#10B981`, Pending Sync / Hold Bill Amber `#F59E0B`, Void / Error Coral `#EF4444`.
- **Reusable Card Primitive**: Build Bento tiles on a shared `BentoCard` widget in `lib/shared/widgets/` using `Material` + `InkWell(borderRadius: ...)` so Android ripple effects clip cleanly to rounded corners.
- **Tile Text Safety**: Always guard compact menu/metric tiles with `maxLines` and `TextOverflow.ellipsis` to prevent overflow on small screens or large system font scales.

## Semi-Headless Reusable Components (`lib/shared/widgets/`)
- **Control Density & Height Parity**: Keep `HTextField` and `HButton` aligned across `small` (`40` dp), `medium` (`48` dp), and `large` (`56` dp) presets so inputs and buttons pair cleanly on the same row.
- **External Top Labels**: Form inputs place labels above the box (`6–8` dp gap) so multi-column form rows stay aligned.
- **Icons**: Prefer `lucide_icons_flutter` (`LucideIcons.*`, e.g., `18` dp) for crisp, consistent UI icons across forms, buttons, and POS cards.
- **Hanjo UI Kit (`H` Prefix)**: Name general-purpose shared UI components with the `H` prefix (`HTextField`, `HButton`, `HChip`, etc.) in `lib/shared/widgets/` (`h_<name>.dart`).
- **Slot-Based Composition**: Prefer `Widget` slots (`child`, `header`, `footer`, `leading`, `trailing`) over rigid primitive-only parameters.
- **Zero Feature Coupling**: Shared components must remain pure UI — never import `features/` or Riverpod providers inside `lib/shared/widgets/`.
