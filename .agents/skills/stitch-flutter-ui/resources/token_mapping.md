# Stitch Design Token Mapping Guide — Academic Life

This reference provides exact conversions from Stitch prototype styles (Tailwind CSS & Material Symbols) to Flutter code in Academic Life.

---

## 1. Project Information in Stitch

- **Project ID**: `14985593879178283406`
- **Project Name**: `Academic Life`
- **MCP Server**: `stitch`

---

## 2. Spacing & Dimensions

| Stitch Tailwind Class | CSS Value | Flutter Representation |
| :--- | :--- | :--- |
| `p-space-xs`, `gap-space-xs`, `gap-1` | `0.25rem` (4px) | `4.0` / `SizedBox(width: 4, height: 4)` |
| `p-space-sm`, `gap-space-sm`, `gap-2` | `0.5rem` (8px) | `8.0` / `EdgeInsets.all(8.0)` |
| `p-space-md`, `gap-space-md`, `gap-4` | `1.0rem` (16px) | `16.0` / `EdgeInsets.all(16.0)` |
| `p-space-lg`, `gap-space-lg`, `gap-6` | `1.5rem` (24px) | `24.0` / `EdgeInsets.all(24.0)` |
| `p-space-xl`, `gap-space-xl`, `gap-8` | `2.0rem` (32px) | `32.0` / `EdgeInsets.all(32.0)` |
| `px-gutter-mobile` | `1.0rem` (16px) | `.withPadding(const EdgeInsets.symmetric(horizontal: 16.0))` |
| `pt-safe`, `pb-safe` | `env(safe-area-inset)` | `.safeArea()` or `EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom)` |

---

## 3. Typography Mapping

| Stitch Class | Font Size / Weight | Academic Life `AppTextStyle` |
| :--- | :--- | :--- |
| `text-label-sm` | 11px / 600 or 700 | `AppTextStyle.bold12` |
| `text-label-md` | 12px / 600 | `AppTextStyle.bold12` |
| `text-body-sm` | 12px / 400 | `AppTextStyle.normal12` |
| `text-body-md` | 14px / 400 | `AppTextStyle.normal14` |
| `text-label-lg` | 14px / 600 | `AppTextStyle.bold14` |
| `text-body-lg` | 16px / 400 | `AppTextStyle.normal16` |
| `text-headline-sm` | 16px / 600 | `AppTextStyle.bold16` |
| `text-headline-md` | 20px / 600 | `AppTextStyle.bold20` |
| `text-headline-lg` | 24px / 600 | `AppTextStyle.bold24` |
| `text-headline-xl` | 30px / 700 | `AppTextStyle.bold24` (or headline large) |

*Rule*: Never use inline `TextStyle(fontSize: ...)`. Always use `AppTextStyle.<style>` with `.copyWith(color: ...)`.

---

## 4. Color System Mapping

| Stitch Color Token | Hex / Role | Flutter Mapping |
| :--- | :--- | :--- |
| `primary` | `#3525cd` (Light) / `#6366f1` (Dark) | `Theme.of(context).colorScheme.primary` |
| `primary-container` | `#4f46e5` / `#8083ff` | `Theme.of(context).colorScheme.primaryContainer` |
| `on-primary` | `#ffffff` / `#1000a9` | `Theme.of(context).colorScheme.onPrimary` |
| `secondary` | `#006591` / `#4edea3` | `Theme.of(context).colorScheme.secondary` |
| `secondary-container`| `#39b8fd` / `#00a572` | `Theme.of(context).colorScheme.secondaryContainer` |
| `surface` / `background` | `#f8f9ff` / `#0f131c` | `Theme.of(context).scaffoldBackgroundColor` |
| `surface-container-lowest` | `#ffffff` / `#0a0e16` | `Theme.of(context).cardColor` |
| `surface-container-low` | `#eff4ff` / `#181c24` | `Theme.of(context).colorScheme.surfaceVariant` |
| `on-surface` | `#0b1c30` / `#dfe2ee` | `Theme.of(context).colorScheme.onSurface` |
| `on-surface-variant` | `#464555` / `#c7c4d7` | `Theme.of(context).colorScheme.outline` |
| `outline` | `#777587` / `#908fa0` | `Theme.of(context).dividerColor` / `colorScheme.outline` |
| `error` | `#ba1a1a` / `#ffb4ab` | `Theme.of(context).colorScheme.error` |
| `tertiary` | `#005338` / `#ffb95f` | `Theme.of(context).colorScheme.tertiary` |

---

## 5. Border Radius Mapping

| Stitch Class | Radius Value | Flutter Mapping |
| :--- | :--- | :--- |
| `rounded-lg` | 8px | `BorderRadius.circular(8.0)` |
| `rounded-xl` | 12px | `BorderRadius.circular(12.0)` |
| `rounded-2xl` | 16px | `BorderRadius.circular(16.0)` |
| `rounded-3xl` | 24px | `BorderRadius.circular(24.0)` |
| `rounded-t-3xl` | Top 24px | `BorderRadius.vertical(top: Radius.circular(24.0))` |
| `rounded-full` | 9999px | `BorderRadius.circular(999.0)` / `BoxShape.circle` |

---

## 6. Icon Mapping (Material Symbols to Flutter Material Icons)

| Stitch Symbol | Flutter Icon |
| :--- | :--- |
| `school` | `Icons.school_outlined` |
| `notifications` | `Icons.notifications_none` |
| `person` | `Icons.person_outline` |
| `view_timeline` | `Icons.view_timeline_outlined` |
| `edit_note` | `Icons.edit_note` |
| `calendar_today` | `Icons.calendar_today_outlined` |
| `calendar_month` | `Icons.calendar_month_outlined` |
| `pie_chart` | `Icons.pie_chart_outline` |
| `delete` | `Icons.delete_outline` |
| `add` | `Icons.add` |
| `close` | `Icons.close` |
| `check` | `Icons.check` |
| `arrow_forward` | `Icons.arrow_forward_ios` |
| `dashboard` | `Icons.dashboard_outlined` |
| `menu_book` | `Icons.menu_book_outlined` |
| `payments` | `Icons.payments_outlined` |
| `account_circle` | `Icons.account_circle_outlined` |
