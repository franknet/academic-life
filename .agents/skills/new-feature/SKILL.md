---
name: new-feature
description: >-
  Use this skill when the user asks to create a new feature, module, or screen
  for the Academic Life app. Guides the agent through scaffolding all Clean
  Architecture layers (domain, data, presentation) with the correct folder
  structure, BLoC triplet, DI registration, and route wiring based on the disciplines feature.
---

# New Feature Scaffolding — Academic Life

This skill guides you through scaffolding and implementing a feature module matching the reference implementation established in `lib/features/disciplines/`.

---

## Clean Architecture Layers (Strict Order)

Follow this creation order:
1. **Domain Layer**: Entities → Repository Contract → Use Cases
2. **Data Layer**: Models (DTOs) → HTTP Requests → Data Sources (API/Local) → Repository Implementation
3. **Presentation Layer**: BLoC Triplet → Components → Pages
4. **Wiring**: Registration in `DependenciesManager` → Route in `MainNavigation` / `mainRouter`

---

## Step 1: Domain Layer (`lib/features/<feature>/domain/`)

### 1a. Entity (`entities/<feature>_entity.dart`)
Pure Dart class with no Flutter imports.
```dart
class DisciplineEntity {
  final String code;
  final String name;
  final String professor;
  final String semester;
  final String? color;
  final List<GradeEntity> grades;

  DisciplineEntity({
    required this.name,
    required this.code,
    required this.professor,
    required this.semester,
    this.color,
    this.grades = const [],
  });
}
```

### 1b. Repository Contract (`repository.dart`)
Abstract contract placed in `domain/repository.dart`.
```dart
abstract class DisciplinesRepository {
  Future<List<DisciplineEntity>> getDisciplines();
}
```

### 1c. Use Cases (`usecases/get_<feature>s_use_case.dart`)
Single responsibility class with `call()` method.
```dart
class GetDisciplinesUseCase {
  final DisciplinesRepository repository;

  GetDisciplinesUseCase({required this.repository});

  Future<List<DisciplineEntity>> call() async {
    return repository.getDisciplines();
  }
}
```

---

## Step 2: Data Layer (`lib/features/<feature>/data/`)

### 2a. Models (`models/<feature>_model.dart`)
Handles `fromJson`, `toJson`, and `.toEntity()`.
```dart
class DisciplineModel {
  final String id;
  final String name;
  final List<GradeModel> grades;

  DisciplineModel({
    required this.id,
    required this.name,
    required this.grades,
  });

  factory DisciplineModel.fromJson(Map<String, dynamic> json) {
    return DisciplineModel(
      id: json['id'],
      name: json['name'],
      grades: json['grades']
          .map<GradeModel>((grade) => GradeModel.fromJson(grade))
          .toList(),
    );
  }

  DisciplineEntity toEntity() {
    return DisciplineEntity(
      code: id,
      name: name,
      professor: "",
      semester: "",
      grades: grades.map((grade) => grade.toEntity()).toList(),
    );
  }

  Map<String, dynamic> toJson() => {'id': id, 'name': name};
}
```

### 2b. HTTP Requests (`datasources/<feature>_request.dart`)
Encapsulates HTTP request configuration extending `HttpRequest` (or convenience classes like `HttpGetRequest`, `HttpPostRequest`).
```dart
import 'package:academic_life/core/networking/http_client.dart';

class DisciplinesRequest extends HttpRequest {
  DisciplinesRequest() : super(url: "/disciplines", method: HttpMethod.get);
}
```

### 2c. Data Sources (`datasources/<feature>_api.dart`)
Injected with `HttpClient`. Calls `client.request(...)` and validates `response.isSuccessful`.
```dart
import 'package:academic_life/core/networking/http_client.dart';
import 'package:academic_life/features/disciplines/data/datasources/disciplines_request.dart';
import 'package:academic_life/features/disciplines/data/models/discipline_model.dart';

class DisciplinesApi {
  final HttpClient client;

  DisciplinesApi({required this.client});

  Future<List<DisciplineModel>> getDisciplines() async {
    final response = await client.request(DisciplinesRequest());
    if (response.isSuccessful) {
      return List<DisciplineModel>.from(
        response.data.map((x) => DisciplineModel.fromJson(x)),
      );
    } else {
      throw Exception('Failed to load disciplines');
    }
  }
}
```

For features persisted in **Cloud Firestore**, create `datasources/<feature>_database.dart` using `package:cloud_firestore/cloud_firestore.dart` (see `lib/features/disciplines/data/datasources/disciplines_database.dart` for the CRUD reference pattern).

### 2d. Repository Implementation (`repository_impl.dart`)
Implements the domain contract, calls datasource, and maps models to entities.
```dart
class DisciplineRepositoryImpl implements DisciplinesRepository {
  final DisciplinesApi disciplinesApi;

  DisciplineRepositoryImpl({required this.disciplinesApi});

  @override
  Future<List<DisciplineEntity>> getDisciplines() async {
    final response = await disciplinesApi.getDisciplines();
    return response.map((discipline) => discipline.toEntity()).toList();
  }
}
```

---

## Step 3: Presentation Layer (`lib/features/<feature>/presentation/`)

### 3a. BLoC Triplet (`bloc/<scope>/`)
- `<scope>_event.dart`: Events extend `Equatable`.
- `<scope>_state.dart`: Immutable state with `copyWith` and status enum.
- `<scope>_bloc.dart`: Handles events with `emit()`, receives use cases via constructor injection:
  ```dart
  class DisciplinesBloc extends Bloc<DisciplinesEvent, DisciplinesState> {
    final GetDisciplinesUseCase useCase;
    DisciplinesBloc({required this.useCase}) : super(DisciplinesInitialState());
  }
  ```
- `<scope>_selectors.dart`: Typedefs for `BlocSelector`.

### 3b. Pages & Components
- Pages in `presentation/pages/`.
- Modular widgets in `presentation/components/`.
- Styling via `AppTextStyle` and `widget_extensions.dart`.
- Static UI strings via `AppLocalizations.of(context)` (`lib/l10n/app_localizations.dart`). Add keys to both `lib/l10n/app_pt.arb` (`pt-BR`) and `lib/l10n/app_en.arb` (`en`) and run `flutter gen-l10n`.

---

## Step 4: Dependency Injection & Routing

### 4a. Create Feature DI module (`lib/di/<feature>_di.dart`):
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

Register it in `DependenciesManager` (`lib/di/dependecies_manager.dart`):
```dart
void init() {
  _getIt.registerLazySingleton<HttpClient>(() => HttpClientDio());
  DisciplinesDI.register(_getIt);
}
```

### 4b. Wire into GoRouter (`lib/main_navigation.dart`):
Wrap page with `BlocProvider` at route level using `DependenciesManager.instance.get<T>()`:
```dart
GoRoute(
  path: MainNavigation.disciplines,
  builder: (context, state) => BlocProvider(
    create: (context) => DependenciesManager.instance.get<DisciplinesBloc>(),
    child: const DisciplinesPage(),
  ),
),
```
