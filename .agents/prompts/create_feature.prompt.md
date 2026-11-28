---
name: create-feature
description: Custom action prompt to scaffold and implement a complete new feature module in Academic Life following Clean Architecture and BLoC.
action: prompt
version: 1.0.0
---

# Action Prompt: Create New Feature Module

Use this prompt to scaffold and implement a brand new feature in the **Academic Life** project.

## Feature Input Parameters

Before generating code, collect or define the following details:
- **Feature Name**: `<feature_name>` (e.g., `schedule`, `exam`, `attendance`, `student`) in singular snake_case.
- **PascalCase Name**: `<FeatureName>` (e.g., `Schedule`, `Exam`, `Attendance`, `Student`).
- **Entity Attributes**: List of attributes (names, types, required/optional).
- **Data Source Strategy**: Local DB only (`drift`), Remote API only (`dio`), or Both.
- **UI Screens Required**: List page, Form/Edit page, Detail page, or all of them.

---

## Execution Steps

Execute the implementation in strict Clean Architecture order:

### 1. Domain Layer (`lib/features/<feature_name>/domain/`)

1. **Entities** (`entities/<feature_name>_entity.dart`):
   - Pure Dart class with **zero Flutter imports** (`package:flutter` or `dart:ui`).
   - Match `DisciplineEntity` and `GradeEntity` patterns.
2. **Repository Contract** (`repository.dart`):
   - Abstract contract: `abstract class <FeatureName>Repository`.
   - Methods return domain entities (e.g., `Future<List<<FeatureName>Entity>> get<FeatureName>s();`).
3. **Use Cases** (`usecases/`):
   - Single-responsibility class with a `call(...)` method:
     ```dart
     class Get<FeatureName>sUseCase {
       final <FeatureName>Repository repository;
       Get<FeatureName>sUseCase({required this.repository});
       Future<List<<FeatureName>Entity>> call() async => repository.get<FeatureName>s();
     }
     ```

### 2. Data Layer (`lib/features/<feature_name>/data/`)

1. **Models / DTOs** (`models/<feature_name>_model.dart`):
   - Match `DisciplineModel` and `GradeModel` patterns.
   - Implement `fromJson(Map<String, dynamic> json)`, `toJson()`, and `toEntity()`.
2. **HTTP Requests** (`datasources/<feature_name>_request.dart`):
   - Match `DisciplinesRequest` pattern: extends `HttpRequest` (or `HttpGetRequest`, `HttpPostRequest`, etc.).
3. **Data Sources** (`datasources/<feature_name>_api.dart`):
   - Match `DisciplinesApi` pattern: receives `HttpClient client` via constructor injection.
   - Calls `client.request(<FeatureName>Request())` and checks `response.isSuccessful`.
4. **Repository Implementation** (`repository_impl.dart`):
   - Class named `<FeatureName>RepositoryImpl implements <FeatureName>Repository`.
   - Injected with `<FeatureName>Api` and maps models to entities via `.map((m) => m.toEntity()).toList()`.

### 3. Presentation Layer (`lib/features/<feature_name>/presentation/`)

1. **BLoC Triplet** (`bloc/<feature_name>/`):
   - `<feature_name>_event.dart`: Base event extends `Equatable`. Concrete events override `props`.
   - `<feature_name>_state.dart`: Marked `@immutable`, extends `Equatable`, implements `copyWith`, and uses a `Status` enum (`initial`, `loading`, `loaded`, `error`).
   - `<feature_name>_bloc.dart`: Injects use cases, registers `on<Event>` handlers. Every event handler **MUST** call `emit()`.
   - `<feature_name>_selectors.dart`: Create `typedef` aliases for `BlocSelector` to optimize widget rebuilds.
2. **Components** (`components/`):
   - Small, reusable UI widgets.
   - Use `AppTextStyle` tokens (`ui/styles/text_styles.dart`).
   - Use `widget_extensions.dart` (`.withPadding()`, `.safeArea()`, `.expanded()`, `.centered()`).
3. **Pages** (`pages/`):
   - Full screen routes.
   - User-facing text must be in **Portuguese (Brazilian)**.
   - UI side effects (snackbars/navigation) inside `BlocListener`.

### 4. Wire Up & Register

1. **Dependency Injection**:
   - Create feature DI module in `lib/di/<feature_name>_di.dart`:
     ```dart
     class <FeatureName>DI {
       static void register(GetIt getIt) {
         // Data Source
         getIt.registerLazySingleton<<FeatureName>Api>(
           () => <FeatureName>Api(client: getIt<HttpClient>()),
         );
         // Repository
         getIt.registerLazySingleton<<FeatureName>Repository>(
           () => <FeatureName>RepositoryImpl(<featureName>Api: getIt<<FeatureName>Api>()),
         );
         // Use Cases
         getIt.registerLazySingleton<Get<FeatureName>sUseCase>(
           () => Get<FeatureName>sUseCase(repository: getIt<<FeatureName>Repository>()),
         );
         // BLoCs (with injected use cases)
         getIt.registerFactory<<FeatureName>Bloc>(
           () => <FeatureName>Bloc(useCase: getIt<Get<FeatureName>sUseCase>()),
         );
       }
     }
     ```
   - Register in `DependenciesManager.init()` (`lib/di/dependecies_manager.dart`):
     ```dart
     <FeatureName>DI.register(_getIt);
     ```
2. **Navigation**:
   - Add route constant in `MainNavigation` (`lib/main_navigation.dart`).
   - Add `GoRoute` in `mainRouter` wrapping the page widget with `BlocProvider`:
     ```dart
     GoRoute(
       path: MainNavigation.<featureRoute>,
       builder: (context, state) => BlocProvider(
         create: (context) => DependenciesManager.instance.get<<FeatureName>Bloc>(),
         child: const <FeatureName>Page(),
       ),
     ),
     ```

### 5. Validation Checklist

- [ ] Domain has zero Flutter dependencies.
- [ ] BLoC state is immutable with copyWith and extends Equatable.
- [ ] No direct state mutations occurred.
- [ ] All repository calls return `Either<Failure, T>`.
- [ ] BlocProvider is configured at route level.
- [ ] User-facing strings are in pt-BR; code & comments in English.
- [ ] Analyzed and verified with `flutter analyze`.

