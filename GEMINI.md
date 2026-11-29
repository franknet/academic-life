# Academic Life (Vida Acadêmica)

A Flutter application for managing academic disciplines, grades, and student performance tracking.

## Tech Stack

- **Flutter** 3.13+ / Dart
- **State Management**: flutter_bloc (BLoC pattern)
- **Navigation**: go_router
- **Dependency Injection**: get_it (via `DependenciesManager` and feature-specific DI modules in `lib/di/`)
- **Value Equality**: equatable
- **Functional Programming**: dartz (`Either<Failure, T>` for error handling)
- **Local Database**: drift (reactive relational DB)
- **HTTP Client**: dio via `HttpClient` abstraction (`HttpClientDio`), using `HttpRequest`, `HttpResponse<T>`, and `HttpException` hierarchy

## Architecture — Clean Architecture (Feature-First)

```
lib/
├── main.dart                        # App entry point (initializes DependenciesManager.instance.init())
├── main_navigation.dart             # GoRouter configuration & route constants (resolves BLoCs via DI)
├── di/                              # Dependency Injection
│   ├── dependecies_manager.dart     # DependenciesManager singleton (initializes core & feature DIs)
│   └── <feature>_di.dart            # Feature DI module (e.g. disciplines_di.dart)
├── core/                            # Shared utilities across all features
│   ├── networking/                  # HttpClient abstraction, HttpRequest, HttpResponse, HttpException + HttpClientDio
│   └── extensions/                  # Dart/Flutter extension methods (widget_extensions.dart)
├── ui/                              # App-wide design system
│   ├── main_theme.dart              # ThemeData configuration
│   └── styles/                      # Design tokens (AppTextStyle constants)
└── features/                        # Feature modules (self-contained)
    └── <feature_name>/
        ├── domain/                  # Business logic (zero Flutter dependencies)
        │   ├── entities/            # Plain Dart classes
        │   ├── repository.dart      # Abstract repository interface
        │   └── usecases/            # Single-purpose business operations with call()
        ├── data/                    # Data access (depends on domain)
        │   ├── models/              # DTOs — fromJson, toJson, toEntity()
        │   ├── datasources/         # Remote (<feature>_api.dart with HttpClient, <feature>_request.dart) and Local sources
        │   └── repository_impl.dart # Concrete repository implementation mapping models to entities
        └── presentation/            # UI (depends on domain & BLoC)
            ├── bloc/
            │   └── <scope>/         # BLoC triplet: events, state, bloc (injected with use cases)
            ├── pages/               # Full-screen routes
            └── components/          # Reusable UI widgets
```

### Dependency Rule

Domain ← Data ← Presentation. Inner layers never import from outer layers.

- **Domain**: Pure Dart. No Flutter framework dependencies. Defines entities, repository contracts, and use cases.
- **Data**: Implements domain contracts. Depends on HttpClient and domain entities. Contains models that map to/from entities via `toEntity()`.
- **Presentation**: BLoC + Flutter widgets. Depends on domain entities and use cases (injected via `DependenciesManager`). Never imports from data directly.

## Dependency Injection Pattern

1. **Feature Module**: Each feature creates `lib/di/<feature>_di.dart`:
   ```dart
   class DisciplinesDI {
     static void register(GetIt getIt) {
       getIt.registerLazySingleton<DisciplinesApi>(() => DisciplinesApi(client: getIt<HttpClient>()));
       getIt.registerLazySingleton<DisciplinesRepository>(() => DisciplineRepositoryImpl(disciplinesApi: getIt<DisciplinesApi>()));
       getIt.registerLazySingleton<GetDisciplinesUseCase>(() => GetDisciplinesUseCase(repository: getIt<DisciplinesRepository>()));
       getIt.registerFactory<DisciplinesBloc>(() => DisciplinesBloc(useCase: getIt<GetDisciplinesUseCase>()));
     }
   }
   ```
2. **Manager**: `DependenciesManager` is a singleton (`DependenciesManager.instance`). `init()` calls core registrations and `<Feature>DI.register(_getIt)`.
3. **Consumer**: Resolved in `mainRouter` via `DependenciesManager.instance.get<T>()`.

## State Management (BLoC)

- Events are input. States are output.
- BLoCs receive use cases through constructor injection.
- States are **always `@immutable`** and use `copyWith` to produce new instances.
- **Never mutate state fields directly** — always emit a new state object.
- Events and states extend `Equatable` for proper equality checks.
- Every `on<Event>` handler must call `emit()`.
- BLoC files come in a triplet: `<scope>_event.dart`, `<scope>_state.dart`, `<scope>_bloc.dart`.
- Selectors: `<scope>_selectors.dart` for `BlocSelector` type aliases.

## Navigation

- **GoRouter** configured in `main_navigation.dart`.
- Route path constants live in the `MainNavigation` class.
- `BlocProvider` wraps the page widget **at the route level** using `DependenciesManager.instance.get<FeatureBloc>()`.

## Conventions

| Area              | Convention                                                    |
| ----------------- | ------------------------------------------------------------- |
| File names        | `snake_case.dart`                                             |
| Classes           | `PascalCase`                                                  |
| Feature scoping   | `<Feature><Type>` — e.g., `DisciplineBloc`, `GradeEntity`    |
| HTTP Requests     | `<Feature>Request` in `data/datasources/<feature>_request.dart`|
| Feature DI        | `<Feature>DI` in `lib/di/<feature>_di.dart`                  |
| Events            | End with `Event` — e.g., `DisciplineFetchEvent`              |
| States            | End with `State` — e.g., `DisciplinePageState`               |
| UI language       | Portuguese (Brazilian) — user-facing strings                  |
| Code language     | English — variables, classes, comments, docs                  |
| Styling           | Use `AppTextStyle` and `mainTheme` — no ad-hoc TextStyles     |
| Widget helpers    | Use extension methods from `widget_extensions.dart`           |
| UI Prototypes     | Stitch project 'Academic Life' (ID: 14985593879178283406) via `stitch-flutter-ui` |
