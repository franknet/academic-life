---
name: stitch-flutter-ui
description: >-
  Use this skill when the user asks to create or implement Flutter page UI
  and components based on screen prototypes from the Stitch 'Academic Life'
  project using the Stitch MCP server. Handles screen discovery, HTML/screenshot
  retrieval, design token mapping, component decomposition, and Flutter code generation.
---

# Stitch to Flutter UI — Academic Life

This skill guides the creation of production-ready Flutter pages and components based on UI screen prototypes from the Stitch **Academic Life** project (`projects/14985593879178283406`) using the Stitch MCP server.

---

## 1. Stitch MCP Server Integration

The Stitch MCP server (`stitch`) provides programmatic access to project prototypes, screen code (HTML/Tailwind), visual screenshots, and design tokens.

### Key MCP Tools

| MCP Tool | Purpose in UI Generation | Example Usage |
| :--- | :--- | :--- |
| `stitch:list_screens` | Lists all screens in the Academic Life project with titles and file references. | `stitch:list_screens(projectId: "14985593879178283406")` |
| `stitch:get_screen` | Retrieves details and file resource names for a specific screen. | `stitch:get_screen(name: "projects/14985593879178283406/screens/<id>")` |
| `stitch:download_file` | Downloads raw HTML code or base64 screenshot. **Do not fetch `downloadUrl` directly.** | `stitch:download_file(name: screen.htmlCode.name)` |
| `stitch:get_project` | Retrieves project design system tokens, typography scales, and theme colors. | `stitch:get_project(name: "projects/14985593879178283406")` |

### Known Academic Life Screens in Stitch

- **Disciplinas**:
  - Regular: `Academic Life — Disciplinas (Modo Claro)`
  - Empty State: `Academic Life — Disciplinas (Sem Dados - Modo Claro)`
  - Tablet: `Academic Life — Disciplinas (Tablet Variant)` & `Academic Life — Disciplinas Sem Dados (Tablet Variant)`
- **Dashboard**:
  - Regular: `Academic Life — Dashboard (Modo Claro)`
  - Empty State: `Academic Life — Dashboard (Sem Dados - Modo Claro)`
  - Tablet: `Academic Life — Dashboard (Tablet Variant)` & `Academic Life — Dashboard Sem Dados (Tablet Variant)`
- **Nova Disciplina & Avaliação**:
  - BottomSheet: `Academic Life — Nova Disciplina (BottomSheet)`
  - Full Page: `Academic Life — Nova Disciplina`
  - Modal (Tablet): `Academic Life — Nova Avaliação Modal (Tablet Variant)`

---

## 2. Standard Workflow: Screen Prototype to Flutter Code

Follow this 5-step workflow whenever implementing a screen:

```
[1. Fetch Screen] ➔ [2. Parse & Token Map] ➔ [3. Decompose Components] ➔ [4. Implement Flutter Code] ➔ [5. Verify & Wire]
```

### Step 1: Discover and Fetch Prototype
1. Call `stitch:list_screens(projectId: "14985593879178283406")` to locate the target screen.
2. Call `stitch:download_file(name: screen.htmlCode.name)` to get the screen's HTML and Tailwind CSS code.
3. Review the DOM hierarchy, Tailwind utility classes, text content, and interactive elements.

### Step 2: Extract & Map Design Tokens

#### Spacing Scale (Tailwind to Flutter)
Stitch generates Tailwind classes with custom spacing tokens:
- `gap-space-xs`, `p-space-xs`: `4.0`
- `gap-space-sm`, `p-space-sm`: `8.0`
- `gap-space-md`, `p-space-md`: `16.0`
- `gap-space-lg`, `p-space-lg`: `24.0`
- `gap-space-xl`, `p-space-xl`: `32.0`
- `px-gutter-mobile`: `16.0` (horizontal page padding)
- `margin-mobile`: `16.0`

#### Border Radius
- `rounded-lg`: `BorderRadius.circular(8.0)`
- `rounded-xl`: `BorderRadius.circular(12.0)`
- `rounded-2xl`: `BorderRadius.circular(16.0)`
- `rounded-3xl` / Sheet top: `BorderRadius.vertical(top: Radius.circular(24.0))`
- `rounded-full`: `BorderRadius.circular(9999.0)` or `CircleAvatar` / `BoxShape.circle`

#### Typography (`AppTextStyle` from `ui/styles/text_styles.dart`)
**Never use inline `TextStyle()`.** Map Tailwind font classes to `AppTextStyle`:
- `text-label-sm` (11px, bold) ➔ `AppTextStyle.bold12` (or `AppTextStyle.normal12`)
- `text-label-md` / `text-body-sm` (12px) ➔ `AppTextStyle.normal12` / `AppTextStyle.bold12`
- `text-body-md` / `text-label-lg` (14px) ➔ `AppTextStyle.normal14` / `AppTextStyle.bold14`
- `text-body-lg` / `text-headline-sm` (16px) ➔ `AppTextStyle.normal16` / `AppTextStyle.bold16`
- `text-headline-md` (20px) ➔ `AppTextStyle.bold20`
- `text-headline-lg` (24px) ➔ `AppTextStyle.bold24`
- Colors: apply `.copyWith(color: ...)` only when specifying theme colors.

#### Color Mapping
Extract semantic color intent from Tailwind classes:
- `bg-primary`, `text-primary` ➔ `Theme.of(context).colorScheme.primary`
- `bg-primary-container`, `text-on-primary-container` ➔ `Theme.of(context).colorScheme.primaryContainer`
- `bg-surface`, `bg-background` ➔ `Theme.of(context).scaffoldBackgroundColor` or `colorScheme.surface`
- `bg-surface-container-lowest` (Card background) ➔ `Theme.of(context).cardColor` or `colorScheme.surfaceVariant`
- `text-on-surface` (Primary text) ➔ `Theme.of(context).colorScheme.onSurface`
- `text-on-surface-variant`, `text-outline` (Muted/Secondary text) ➔ `Theme.of(context).colorScheme.outline`
- `bg-error`, `text-error` ➔ `Theme.of(context).colorScheme.error`
- `bg-secondary` / `bg-secondary-fixed` ➔ `Theme.of(context).colorScheme.secondary`

#### Material Symbols to Flutter Icons
Stitch uses `<span class="material-symbols-outlined">icon_name</span>`. Map directly:
- `school` ➔ `Icons.school`
- `notifications` ➔ `Icons.notifications_outlined`
- `person` ➔ `Icons.person_outline`
- `view_timeline` ➔ `Icons.timeline` / `Icons.view_timeline_outlined`
- `edit_note` ➔ `Icons.edit_note`
- `calendar_today` / `calendar_month` ➔ `Icons.calendar_today_outlined`
- `pie_chart` ➔ `Icons.pie_chart_outline`
- `delete` ➔ `Icons.delete_outline`
- `add` ➔ `Icons.add`
- `close` ➔ `Icons.close`
- `check` ➔ `Icons.check`
- `dashboard` ➔ `Icons.dashboard_outlined`
- `menu_book` ➔ `Icons.menu_book_outlined`
- `payments` ➔ `Icons.payments_outlined`
- `account_circle` ➔ `Icons.account_circle_outlined`

---

## 3. Component Decomposition Rules

Never dump an entire Stitch screen into a single monolithic widget.

### Clean Decomposition Strategy
1. **Screen Page** (`lib/features/<feature>/presentation/pages/<feature>_page.dart`):
   - Handles `Scaffold`, `AppBar` or sliver app bar, pull-to-refresh, floating action button.
   - Hosts `BlocBuilder` / `BlocConsumer` to handle loading, success, empty ("Sem Dados"), and error states.
2. **Atomic Components** (`lib/features/<feature>/presentation/components/`):
   - **Header / Summary Cards**: e.g. `discipline_insight_item.dart`, `semester_summary_card.dart`.
   - **List Items**: e.g. `discipline_item.dart`, `evaluation_item.dart`.
   - **Empty State**: e.g. `discipline_empty_state.dart` (mirrors Stitch "Sem Dados" screens).
   - **BottomSheets / Modals**: e.g. `new_discipline_bottom_sheet.dart`, `new_grade_bottom_sheet.dart`.
   - **Form Fields / Selectors**: e.g. `evaluation_type_chips.dart`, `grade_input_field.dart`.

### Strict Academic Life UI Conventions
- **Use `widget_extensions.dart`**:
  - `widget.withPadding(const EdgeInsets.all(16.0))`
  - `widget.expanded()`
  - `widget.centered()`
  - `widget.safeArea()`
  - `widget.sliver()`
- **All static UI copy must use `AppLocalizations` (no hardcoded strings)**:
  - Never hardcode user-facing text directly in widgets.
  - Add every static string key to both `lib/l10n/app_pt.arb` (template, Brazilian Portuguese `pt-BR`, copied from the Stitch prototype) and `lib/l10n/app_en.arb` (English `en`).
  - Run `flutter gen-l10n` (also configured as `preLaunchTask` in `.vscode/launch.json`) and access via `final l10n = AppLocalizations.of(context);`.
  - Import: `import 'package:academic_life/l10n/app_localizations.dart';`
  - Example keys: `disciplinesTitle` (`"Disciplinas"` / `"Disciplines"`), `disciplinesEmptyTitle` (`"Sem disciplinas cadastradas"` / `"No disciplines registered"`), `averageLabel` (`"Média Geral"` / `"Overall Average"`), `addEvaluationAction` (`"Adicionar Avaliação"` / `"Add Evaluation"`).
- **Code identifiers and comments must be in English**:
  - Class names, variable names, and comments in English (`class DisciplineEmptyState`, `final String title`).

---

## 4. Code Examples

### 4a. Page Implementation with BLoC and Empty State
```dart
import 'package:academic_life/core/extensions/widget_extensions.dart';
import 'package:academic_life/features/disciplines/presentation/bloc/disciplines/disciplines_bloc.dart';
import 'package:academic_life/features/disciplines/presentation/bloc/disciplines/disciplines_state.dart';
import 'package:academic_life/features/disciplines/presentation/components/discipline_empty_state.dart';
import 'package:academic_life/features/disciplines/presentation/components/discipline_item.dart';
import 'package:academic_life/features/disciplines/presentation/components/disciplines_insight_item.dart';
import 'package:academic_life/l10n/app_localizations.dart';
import 'package:academic_life/ui/styles/text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DisciplinesPage extends StatelessWidget {
  const DisciplinesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.disciplinesTitle),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () => _openNewDisciplineSheet(context),
          ),
        ],
      ),
      body: BlocBuilder<DisciplinesBloc, DisciplinesState>(
        builder: (context, state) {
          if (state is DisciplinesLoadingState) {
            return const CircularProgressIndicator().centered();
          }

          if (state is DisciplinesLoadedState && state.disciplines.isEmpty) {
            return const DisciplineEmptyState().centered();
          }

          return CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: Row(
                  spacing: 8.0,
                  children: [
                    DisciplinesInsightItem(title: l10n.overallAverage, value: '8,7').expanded(),
                    DisciplinesInsightItem(title: l10n.approvedCount, value: '1').expanded(),
                    DisciplinesInsightItem(title: l10n.failedCount, value: '0').expanded(),
                  ],
                ).withPadding(const EdgeInsets.all(16.0)),
              ),
              SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    final discipline = state.disciplines[index];
                    return DisciplineItem(discipline: discipline);
                  },
                  childCount: state.disciplines.length,
                ),
              ),
            ],
          ).safeArea();
        },
      ),
    );
  }

  void _openNewDisciplineSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.0)),
      ),
      builder: (sheetContext) => const NewDisciplineBottomSheet(),
    );
  }
}
```

### 4b. BottomSheet Component (Mapped from Stitch `<aside>`)
```dart
import 'package:academic_life/core/extensions/widget_extensions.dart';
import 'package:academic_life/l10n/app_localizations.dart';
import 'package:academic_life/ui/styles/text_styles.dart';
import 'package:flutter/material.dart';

class NewDisciplineBottomSheet extends StatelessWidget {
  const NewDisciplineBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);

    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Drag handle
          Container(
            width: 48,
            height: 5,
            decoration: BoxDecoration(
              color: theme.colorScheme.outline.withOpacity(0.4),
              borderRadius: BorderRadius.circular(10),
            ),
          ).centered().withPadding(const EdgeInsets.symmetric(vertical: 12.0)),

          // Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(l10n.newEvaluationTitle, style: AppTextStyle.bold20),
                  Text(
                    l10n.newEvaluationSubtitle,
                    style: AppTextStyle.normal12.copyWith(color: theme.colorScheme.outline),
                  ),
                ],
              ),
              IconButton(
                icon: const Icon(Icons.close),
                onPressed: () => Navigator.of(context).pop(),
              ),
            ],
          ).withPadding(const EdgeInsets.symmetric(horizontal: 16.0)),

          // Form fields
          // ... inputs using AppTextStyle and InputDecoration ...
        ],
      ).safeArea(),
    );
  }
}
```

---

## 5. Verification Checklist

Before finishing any Flutter UI implementation based on Stitch:
1. [ ] **Screen Fidelity**: All visual sections (header, stats, cards, actions, empty states) from the Stitch prototype are represented.
2. [ ] **Localization**: All static user-facing strings use `AppLocalizations.of(context)` with keys registered in both `lib/l10n/app_pt.arb` (`pt-BR`) and `lib/l10n/app_en.arb` (`en`), and `flutter gen-l10n` ran cleanly.
3. [ ] **Design Tokens**: `AppTextStyle` used for all typography; `widget_extensions.dart` used for padding/expanded/safeArea.
4. [ ] **Icons**: All Material Symbols from Stitch correctly mapped to Flutter `Icons.*`.
5. [ ] **BLoC Integration**: Dynamic state uses `BlocBuilder`/`BlocSelector`/`BlocConsumer`.
6. [ ] **Static Analysis**: `flutter analyze` passes with zero issues.
