---
name: architecture-overview
description: >-
  Reference guide for the Academic Life project architecture, folder structure,
  Clean Architecture layer dependencies, and coding conventions based on the disciplines feature.
---

# Architecture Overview — Academic Life

Academic Life (Vida Acadêmica) is a Flutter application structured around **Clean Architecture (Feature-First)** and the **BLoC pattern**. The reference implementation is located in `lib/features/disciplines/`.

## Layer Dependencies & Direction

```
Domain (Entities, Repository Contract, UseCases)
   ▲
   │ depends on domain
Data (Models/DTOs, DataSources/API, RepositoryImpl)
   ▲
   │ depends on domain & bloc
Presentation (BLoC Triplet, Pages, Components)
```

The Dependency Rule: **Domain is independent of all outer layers.** Data and Presentation depend on Domain. Presentation never directly depends on Data.

---

## Directory Layout (Feature Standard: `disciplines`)

```
lib/
├── di/
│   ├── dependecies_manager.dart     # DependenciesManager singleton (initializes core & feature DIs)
│   └── disciplines_di.dart          # DisciplinesDI feature registration (DataSources, Repos, UseCases, BLoCs)
├── core/
│   ├── networking/                  # HttpClient abstraction, HttpRequest, HttpResponse, HttpException + HttpClientDio
│   └── extensions/widget_extensions.dart # Flutter widget extensions
├── ui/
│   ├── main_theme.dart              # Global ThemeData
│   └── styles/text_styles.dart      # AppTextStyle typography constants
└── features/
    └── disciplines/
        ├── domain/                  # Business Rules (Zero Flutter dependencies)
        │   ├── entities/
        │   │   ├── discipline_entity.dart
        │   │   └── grade_entity.dart
        │   ├── repository.dart      # abstract class DisciplinesRepository
        │   └── usecases/
        │       └── get_disciplines_use_case.dart
        ├── data/                    # Data Access & Mapping
        │   ├── datasources/
        │   │   ├── disciplines_api.dart       # Receives HttpClient, calls client.request(...)
        │   │   ├── disciplines_database.dart  # Cloud Firestore CRUD datasource (FirebaseFirestore)
        │   │   └── disciplines_request.dart   # Extends HttpRequest
        │   ├── models/
        │   │   ├── discipline_model.dart      # fromJson, toJson, toEntity
        │   │   └── grade_model.dart
        │   └── repository_impl.dart           # Implements DisciplinesRepository
        └── presentation/            # User Interface & State Management
            ├── bloc/
            │   ├── discipline/      # Single discipline form & state (receives usecase)
            │   │   ├── discipline_event.dart
            │   │   ├── discipline_state.dart
            │   │   ├── discipline_bloc.dart
            │   │   └── discipline_selectors.dart
            │   └── disciplines/     # Disciplines listing (receives usecase)
            │       ├── disciplines_event.dart
            │       ├── disciplines_state.dart
            │       └── disciplines_bloc.dart
            ├── components/          # Reusable feature widgets
            │   ├── discipline_item.dart
            │   ├── discipline_grade_item.dart
            │   └── disiciplines_insight_item.dart
            └── pages/               # Screen widgets
                ├── discipline_page.dart
                └── disciplines_page.dart
```

---

## Conventions & Rules

- **Localization & Languages**: All static user-visible UI labels must use `AppLocalizations.of(context)` (`lib/l10n/app_localizations.dart`), with keys in both `lib/l10n/app_pt.arb` (`pt-BR`) and `lib/l10n/app_en.arb` (`en`). English for code, class names, files, and comments.
- **Styling**: Always use tokens from `AppTextStyle` and extension methods from `widget_extensions.dart` (`.withPadding()`, `.safeArea()`, `.expanded()`, `.centered()`).
- **BLoCs**: Must receive use cases via constructor injection. Every event handler must call `emit()`.
- **Dependency Injection**: Each feature defines its own DI module (`lib/di/<feature>_di.dart`) with `static void register(GetIt getIt)`. Registered centrally via `DependenciesManager.instance.init()`.
- **Navigation**: Registered in `lib/main_navigation.dart` via GoRouter with `BlocProvider` configured at route level resolving BLoCs through `DependenciesManager.instance.get<T>()`.
