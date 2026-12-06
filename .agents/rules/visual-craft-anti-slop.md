# Visual Craft & Anti-AI-Slop Standards

Guidelines to keep `hanjo_mobile` UI distinct, tactile, fast for cashiers, and free from generic "AI template" layouts.

## 1. Anti-Slop Principles (What to Avoid)
- **No Repetitive Template Cards**: Do not force every dashboard or screen into identical stacked boxes. Match layout density to cashier speed (e.g., compact scannable menu grid + crisp persistent order summary).
- **No Plain Single-Card Form Screens**: Login, PIN lock, and shift-open screens must have intentional hierarchy (brand context, tonal surface layering, and structured spacing), not just a lone white card floating on an empty screen.
- **No Default Unstyled Outlined Boxes**: Avoid generic `OutlineInputBorder` + `CircularProgressIndicator` defaults when a tonal filled input or domain-themed indicator fits better.

## 2. Composition & POS Clarity
- **Asymmetric Bento Mosaics**: On shift/dashboard views, mix `2x1` hero revenue/sync tiles, `1x1` compact metric tiles, and `1x2` recent order/queue cards.
- **Surface Depth**: Layer Material 3 surface roles (`surface`, `surfaceContainerLowest`, `surfaceContainerLow`, `surfaceContainer`, `surfaceContainerHighest`) so menu cards, modifier sheets, and cart panels have crisp contrast in both Light and Dark modes.
- **Always-Visible Sync & Shift Status**: Keep a subtle, unambiguous pill in the header showing online/offline + pending sync count without blocking cashier flow.

## 3. Coffee Shop POS Palette & Typography
- **Semantic POS Accents** (paired with Vibrant Orange primary `#FF7F00` & soft tint `#FFF3E6`):
  - Paid / Synced / Active Shift: Emerald (`Color(0xFF10B981)` / `Color(0xFF059669)`)
  - Pending Sync / Open Bill / Hold: Amber (`Color(0xFFF59E0B)` / `Color(0xFFD97706)`)
  - Void / Failed Sync / Out of Stock: Coral Red (`Color(0xFFEF4444)`)
- **Typography Contrast**:
  - Use `Plus Jakarta Sans` (`display*`, `headline*`, `title*`) with tight letter-spacing (`-0.5` to `-0.3`) and bold weights for headings, prices, and totals.
  - Use `IBM Plex Sans` (`body*`, `label*`) for readable menu descriptions, modifier chips, and receipt/order details.
  - Note: For guaranteed offline rendering, bundle `.ttf` font assets under `assets/fonts/` before production release.
