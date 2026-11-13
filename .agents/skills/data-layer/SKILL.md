---
name: data-layer
description: >-
  Use this skill when creating or modifying the data layer for a feature in Academic Life,
  including models/DTOs, datasources (such as DisciplinesApi with HttpClient),
  and repository implementations (such as DisciplineRepositoryImpl).
---

# Data Layer — Academic Life

This skill outlines the concrete standards and code implementations for the Data Layer, based directly on the reference implementation in `lib/features/disciplines/data/`.

## Architecture & Structure

```
lib/features/<feature>/data/
├── datasources/
│   └── <feature>_api.dart             # e.g., disciplines_api.dart (Remote datasource via HttpClient)
├── models/
│   ├── <feature>_model.dart           # e.g., discipline_model.dart (DTO with fromJson/toJson/toEntity)
│   └── <sub_entity>_model.dart        # e.g., grade_model.dart
└── repository_impl.dart               # Concrete implementation of domain repository contract
```

The Data Layer **depends on the Domain Layer** (imports domain entities and repository contracts), but domain **never imports from data**.

---

## 1. Models (DTOs)

Models are data-transfer objects responsible for JSON serialization/deserialization and mapping into domain entities.

### Reference Implementation: `DisciplineModel`
Path: `lib/features/disciplines/data/models/discipline_model.dart`

```dart
import 'package:academic_life/features/disciplines/data/models/grade_model.dart';
import 'package:academic_life/features/disciplines/domain/entities/discipline_entity.dart';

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

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
    };
  }
}
```

### Reference Implementation: `GradeModel`
Path: `lib/features/disciplines/data/models/grade_model.dart`

```dart
import 'package:academic_life/features/disciplines/domain/entities/grade_entity.dart';

class GradeModel {
  final String id;
  final String name;

  GradeModel({required this.id, required this.name});

  factory GradeModel.fromJson(Map<String, dynamic> json) {
    return GradeModel(id: json['id'], name: json['name']);
  }

  GradeEntity toEntity() {
    return GradeEntity(code: id, label: name);
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'name': name};
  }
}
```

---

## 2. Data Sources (API / Local)

Data sources handle raw communication with external APIs or local persistence.

### Reference Implementation: `DisciplinesApi`
Path: `lib/features/disciplines/data/datasources/disciplines_api.dart`

```dart
import 'package:academic_life/core/networking/http_client.dart';
import 'package:academic_life/features/disciplines/data/models/discipline_model.dart';

class DisciplinesApi {
  final HttpClient client;

  DisciplinesApi({required this.client});

  Future<List<DisciplineModel>> getDisciplines() async {
    // Call to data source via client
    return [];
  }
}
```

---

## 3. Repository Implementation

Repository implementations fulfill the abstract contract defined in the domain layer (`domain/repository.dart`). They map models to domain entities.

### Reference Implementation: `DisciplineRepositoryImpl`
Path: `lib/features/disciplines/data/repository_impl.dart`

```dart
import 'package:academic_life/features/disciplines/data/datasources/disciplines_api.dart';
import 'package:academic_life/features/disciplines/domain/entities/discipline_entity.dart';
import 'package:academic_life/features/disciplines/domain/repository.dart';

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

## 4. Dependency Injection Registration

Feature dependencies are registered in a dedicated module file `lib/di/<feature>_di.dart`:

### Reference Implementation: `DisciplinesDI`
Path: `lib/di/disciplines_di.dart`

```dart
import 'package:academic_life/core/networking/http_client.dart';
import 'package:get_it/get_it.dart';
import 'package:academic_life/features/disciplines/data/datasources/disciplines_api.dart';
import 'package:academic_life/features/disciplines/data/repository_impl.dart';
import 'package:academic_life/features/disciplines/domain/repository.dart';
import 'package:academic_life/features/disciplines/domain/usecases/get_disciplines_use_case.dart';
import 'package:academic_life/features/disciplines/presentation/bloc/discipline/discipline_bloc.dart';
import 'package:academic_life/features/disciplines/presentation/bloc/disciplines/disciplines_bloc.dart';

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
    getIt.registerFactory<DisciplineBloc>(
      () => DisciplineBloc(getDisciplinesUseCase: getIt<GetDisciplinesUseCase>()),
    );
  }
}
```

Then hook it up in `lib/di/dependecies_manager.dart`:

```dart
void init() {
  _getIt.registerLazySingleton<HttpClient>(() => HttpClientDio());
  DisciplinesDI.register(_getIt);
}
```

---

## Data Layer Rules & Checklist

- [ ] Models live in `data/models/` and implement `fromJson`, `toJson`, and `toEntity()`.
- [ ] Nested models parse collections using `.map(...).toList()`.
- [ ] Data sources live in `data/datasources/` and receive `HttpClient` via constructor injection.
- [ ] Repository implementations live in `data/repository_impl.dart` and implement the domain contract.
- [ ] Domain entities are returned from repositories by calling `.toEntity()`.
- [ ] Data sources and repositories are registered in `DependenciesManager`.
