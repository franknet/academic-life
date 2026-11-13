# Agent Rules — Academic Life

## Creating New Features

When asked to create a new feature, follow this exact order:

1. **Domain layer first** — Create entities, repository interface (abstract class), and use cases.
2. **Data layer second** — Create models (DTOs with `fromJson`/`toJson`/`toEntity`), data sources, and repository implementation.
3. **Presentation layer last** — Create BLoC (events → state → bloc), then pages and components.
4. **Wire it up** — Register in get_it, add routes to `MainNavigation` and `mainRouter`.

## BLoC Rules (Strict)

- Always create the **full triplet**: `<scope>_event.dart`, `<scope>_state.dart`, `<scope>_bloc.dart`.
- States **must** be annotated `@immutable` and provide a `copyWith` method.
- **Never mutate state fields directly.** Always emit a brand-new state via `copyWith`.
- Events and states **must** extend `Equatable` and override `props`.
- Every `on<Event>` handler **must** call `emit()` — a handler that doesn't emit is a bug.
- Use `BlocSelector` type aliases in a `<scope>_selectors.dart` file for granular rebuilds.

## Domain Rules

- Entities are **plain Dart classes** — no Flutter framework imports (`dart:ui`, `package:flutter`).
- Repository interfaces (abstract classes) live in `domain/repositories/`.
- Use cases live in `domain/usecases/`. Each use case is a single class with a `call()` method.
- Use `dartz` `Either<Failure, T>` as the return type for repositories and use cases.

## Data Rules

- Models (DTOs) live in `data/models/`. They handle JSON serialization and conversion to/from domain entities.
- Remote data sources use `dio` (through the `HttpClient` abstraction in `core/networking/`).
- Local data sources use `drift` database tables.
- Repository implementations live in `data/repositories/` and implement the domain interface.

## Dependency Injection

- Use `get_it` as the service locator.
- Register data sources, repositories, use cases, and BLoCs.
- BLoCs receive use cases through constructor injection.
- Repositories receive data sources through constructor injection.

## Navigation

- Add new route path constants to the `MainNavigation` class in `main_navigation.dart`.
- Add the `GoRoute` entry to the `mainRouter`.
- Wrap the page with `BlocProvider` **at the route level**, not inside the page widget.

## UI & Styling

- Use `AppTextStyle` constants from `ui/styles/text_styles.dart`. Do not create inline `TextStyle()`.
- Use `mainTheme` for colors. Access via `Theme.of(context)`.
- Use extension methods from `core/extensions/widget_extensions.dart`:
  - `.withPadding()` instead of wrapping with `Padding`
  - `.expanded()` instead of wrapping with `Expanded`
  - `.safeArea()` instead of wrapping with `SafeArea`
  - `.centered()` instead of wrapping with `Center`
  - `.sliver()` instead of wrapping with `SliverToBoxAdapter`
- Components (reusable widgets) go in `presentation/components/`.
- Pages (full-screen routes) go in `presentation/pages/`.

## File Naming

- Pattern: `<feature>_<type>.dart`
- Examples: `discipline_entity.dart`, `discipline_bloc.dart`, `discipline_page.dart`, `discipline_repository.dart`, `discipline_model.dart`

## Error Handling

- Define failure classes in `core/error/` (e.g., `ServerFailure`, `CacheFailure`).
- Repositories return `Either<Failure, T>` — never throw exceptions across layer boundaries.
- BLoCs handle failures by emitting error states with a message, never by rethrowing.
