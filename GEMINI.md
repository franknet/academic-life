# Academic Life (Vida Acadêmica)

A Flutter application for managing academic disciplines, grades, and student performance tracking.

## Tech Stack

- **Flutter** 3.13+ / Dart
- **State Management**: flutter_bloc (BLoC pattern)
- **Navigation**: go_router
- **Dependency Injection**: get_it
- **Value Equality**: equatable
- **Functional Programming**: dartz (`Either<Failure, T>` for error handling)
- **Local Database**: drift (reactive relational DB)
- **HTTP Client**: dio (wrapped behind `HttpClient` abstraction)

## Architecture — Clean Architecture (Feature-First)

```
lib/
├── main.dart                        # App entry point
├── main_navigation.dart             # GoRouter configuration & route constants
├── core/                            # Shared utilities across all features
│   ├── di/                          # get_it service locator setup
│   ├── error/                       # Failure classes for dartz Either
│   ├── networking/                  # HttpClient abstraction + Dio implementation
│   └── extensions/                  # Dart/Flutter extension methods
├── ui/                              # App-wide design system
│   ├── main_theme.dart              # ThemeData configuration
│   └── styles/                      # Design tokens (text styles, colors, spacing)
└── features/                        # Feature modules (self-contained)
    └── <feature_name>/
        ├── domain/                  # Business logic (innermost layer, no dependencies)
        │   ├── entities/            # Business objects (plain Dart classes)
        │   ├── repositories/        # Abstract repository interfaces
        │   └── usecases/            # Single-purpose business operations
        ├── data/                    # Data access (depends on domain)
        │   ├── models/              # DTOs — serialization/deserialization
        │   ├── datasources/         # Remote (Dio) and Local (Drift) sources
        │   └── repositories/        # Concrete repository implementations
        └── presentation/           # UI (depends on domain, uses BLoC)
            ├── bloc/
            │   └── <scope>/         # BLoC triplet: events, state, bloc
            ├── pages/               # Full-screen routes
            └── components/          # Reusable UI widgets
```

### Dependency Rule

Domain ← Data ← Presentation. Inner layers never import from outer layers.

- **Domain**: Pure Dart. No Flutter, no packages (except equatable/dartz). Defines entities, repository contracts, and use cases.
- **Data**: Implements domain contracts. Depends on dio, drift, and domain entities. Contains models that map to/from entities.
- **Presentation**: BLoC + Flutter widgets. Depends on domain entities and use cases (injected via get_it). Never imports from data directly.

## State Management (BLoC)

- Events are input. States are output.
- States are **always `@immutable`** and use `copyWith` to produce new instances.
- **Never mutate state fields directly** — always emit a new state object.
- Events and states extend `Equatable` for proper equality checks.
- BLoC files come in a triplet: `<scope>_event.dart`, `<scope>_state.dart`, `<scope>_bloc.dart`.
- Optional: `<scope>_selectors.dart` for `BlocSelector` type aliases.

## Navigation

- **GoRouter** configured in `main_navigation.dart`.
- Route path constants live in the `MainNavigation` class.
- `BlocProvider` wraps the page widget **at the route level** (inside the GoRoute builder), not inside the page itself.

## Conventions

| Area              | Convention                                                    |
| ----------------- | ------------------------------------------------------------- |
| File names        | `snake_case.dart`                                             |
| Classes           | `PascalCase`                                                  |
| Feature scoping   | `<Feature><Type>` — e.g., `DisciplineBloc`, `GradeEntity`    |
| Events            | End with `Event` — e.g., `DisciplineFetchEvent`              |
| States            | End with `State` — e.g., `DisciplinePageState`               |
| UI language       | Portuguese (Brazilian) — user-facing strings                  |
| Code language     | English — variables, classes, comments, docs                  |
| Styling           | Use `AppTextStyle` and `mainTheme` — no ad-hoc TextStyles     |
| Widget helpers    | Use extension methods from `widget_extensions.dart`           |
