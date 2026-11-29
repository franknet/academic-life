# Agent Rules — Academic Life

## Creating New Features

When asked to create a new feature, follow this exact order:

1. **Domain layer first** — Create entities (`domain/entities/`), repository contract (`domain/repository.dart`), and use cases (`domain/usecases/`).
2. **Data layer second** — Create models (`data/models/` with `fromJson`/`toJson`/`toEntity`), HTTP requests (`data/datasources/<feature>_request.dart`), data source (`data/datasources/<feature>_api.dart`), and repository implementation (`data/repository_impl.dart`).
3. **Presentation layer third** — Create BLoC triplet (`presentation/bloc/<scope>/`), components, and pages.
4. **Wire it up** — Create `lib/di/<feature>_di.dart`, register in `DependenciesManager.init()`, and add routes to `MainNavigation` and `mainRouter` with `BlocProvider` resolving via `DependenciesManager.instance.get<T>()`.

## BLoC Rules (Strict)

- Always create the **full triplet**: `<scope>_event.dart`, `<scope>_state.dart`, `<scope>_bloc.dart` (plus `<scope>_selectors.dart` for selector aliases).
- States **must** be annotated `@immutable` and provide a `copyWith` method.
- **Never mutate state fields directly.** Always emit a brand-new state via `copyWith`.
- Events and states **must** extend `Equatable` and override `props`.
- Every `on<Event>` handler **must** call `emit()` — a handler that doesn't emit is a bug.
- BLoCs **must receive use cases via constructor injection**:
  ```dart
  class DisciplinesBloc extends Bloc<DisciplinesEvent, DisciplinesState> {
    final GetDisciplinesUseCase useCase;
    DisciplinesBloc({required this.useCase}) : super(DisciplinesInitialState());
  }
  ```
- Use `BlocSelector` type aliases in a `<scope>_selectors.dart` file for granular rebuilds.

## Domain Rules

- Entities are **plain Dart classes** — zero Flutter framework imports (`dart:ui`, `package:flutter`).
- Repository interface (abstract class) lives in `domain/repository.dart`.
- Use cases live in `domain/usecases/`. Each use case has constructor injection and a `call()` method:
  ```dart
  class GetDisciplinesUseCase {
    final DisciplinesRepository repository;
    GetDisciplinesUseCase({required this.repository});
    Future<List<DisciplineEntity>> call() async => repository.getDisciplines();
  }
  ```

## Data Rules

- Models (DTOs) live in `data/models/`. They handle JSON serialization (`fromJson`/`toJson`) and conversion to/from domain entities (`toEntity`).
- HTTP Requests live in `data/datasources/<feature>_request.dart` and extend `HttpRequest` (or convenience classes `HttpGetRequest`, `HttpPostRequest`, etc.) from `core/networking/http_client.dart`.
- Remote data sources live in `data/datasources/<feature>_api.dart` and receive `HttpClient` via constructor injection. They execute requests via `client.request(...)`, inspect `response.isSuccessful`, parse `response.data`, and handle or propagate `HttpException` types (`HttpNetworkException`, `HttpTimeoutException`, `HttpUnauthorizedException`, etc.).
- Repository implementations live in `data/repository_impl.dart` and implement the domain contract, mapping models to entities using `.map((item) => item.toEntity()).toList()`.

## Dependency Injection (Strict Convention)

- Each feature creates its own DI module: `lib/di/<feature>_di.dart`.
- The DI class implements a static `register(GetIt getIt)` method:
  ```dart
  class DisciplinesDI {
    static void register(GetIt getIt) {
      // Data Sources
      getIt.registerLazySingleton<DisciplinesApi>(
        () => DisciplinesApi(client: getIt<HttpClient>()),
      );
      // Repositories
      getIt.registerLazySingleton<DisciplinesRepository>(
        () => DisciplineRepositoryImpl(disciplinesApi: getIt<DisciplinesApi>()),
      );
      // Use Cases
      getIt.registerLazySingleton<GetDisciplinesUseCase>(
        () => GetDisciplinesUseCase(repository: getIt<DisciplinesRepository>()),
      );
      // BLoCs
      getIt.registerFactory<DisciplinesBloc>(
        () => DisciplinesBloc(useCase: getIt<GetDisciplinesUseCase>()),
      );
    }
  }
  ```
- Call `<Feature>DI.register(_getIt)` inside `DependenciesManager.init()` in `lib/di/dependecies_manager.dart`.
- Use `DependenciesManager.instance.get<T>()` to resolve dependencies.

## Navigation

- Add new route path constants to the `MainNavigation` class in `main_navigation.dart`.
- Wrap the page with `BlocProvider` **at the route level** using `DependenciesManager.instance.get<T>()`:
  ```dart
  GoRoute(
    path: MainNavigation.disciplines,
    builder: (context, state) => BlocProvider(
      create: (context) => DependenciesManager.instance.get<DisciplinesBloc>(),
      child: const DisciplinesPage(),
    ),
  ),
  ```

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
- User-facing text must be in Brazilian Portuguese (`pt-BR`). Code, identifiers, and comments in English.
- Screen prototypes are maintained in Stitch (`Academic Life` project ID: `14985593879178283406`) and converted using the `stitch-flutter-ui` skill.

## File Naming

- Pattern: `<feature>_<type>.dart` (or `repository.dart`, `repository_impl.dart`, `<feature>_di.dart`, `<feature>_request.dart`)
- Examples: `discipline_entity.dart`, `discipline_bloc.dart`, `discipline_page.dart`, `disciplines_api.dart`, `disciplines_request.dart`, `disciplines_di.dart`
