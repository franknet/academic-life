---
name: domain-layer
description: >-
  Use this skill when designing or modifying the domain layer for a feature in Academic Life,
  including domain entities, repository contracts, and use cases, based on the disciplines implementation.
---

# Domain Layer — Academic Life

This skill defines the patterns, rules, and reference implementations for the Domain Layer, established in `lib/features/disciplines/domain/`.

The Domain Layer is the core business layer of the application. It has **zero dependencies on the Flutter framework (`dart:ui` or `package:flutter`)** and **never imports from the data or presentation layers**.

---

## Architecture & Structure

```
lib/features/<feature>/domain/
├── entities/
│   ├── <feature>_entity.dart          # e.g., discipline_entity.dart (Business models)
│   └── <sub_entity>_entity.dart       # e.g., grade_entity.dart
├── repository.dart                    # e.g., repository.dart (abstract DisciplinesRepository contract)
└── usecases/
    └── get_<feature>_use_case.dart    # e.g., get_disciplines_use_case.dart (Single-purpose operation)
```

---

## 1. Domain Entities

Entities represent pure business objects. They are plain Dart classes.

### Reference Implementation: `DisciplineEntity`
Path: `lib/features/disciplines/domain/entities/discipline_entity.dart`

```dart
import 'package:academic_life/features/disciplines/domain/entities/grade_entity.dart';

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

### Reference Implementation: `GradeEntity`
Path: `lib/features/disciplines/domain/entities/grade_entity.dart`

```dart
class GradeEntity {
  String code;
  String label;
  String grade;
  int? weight;
  bool editing;

  GradeEntity({
    required this.code,
    this.label = "",
    this.grade = "",
    this.weight,
    this.editing = false,
  });

  GradeEntity copy({
    String? code,
    String? label,
    String? grade,
    int? weight,
    bool? editing,
  }) {
    return GradeEntity(
      code: code ?? this.code,
      label: label ?? this.label,
      grade: grade ?? this.grade,
      weight: weight ?? this.weight,
      editing: editing ?? this.editing,
    );
  }

  void update({String? label, String? grade, int? weight, bool? editing}) {
    this.label = label ?? this.label;
    this.grade = grade ?? this.grade;
    this.weight = weight ?? this.weight;
    this.editing = editing ?? this.editing;
  }
}
```

---

## 2. Repository Contract (Interface)

The repository contract defines what data operations exist without knowing anything about how or where data is fetched (network, database, cache).

### Reference Implementation: `DisciplinesRepository`
Path: `lib/features/disciplines/domain/repository.dart`

```dart
import 'package:academic_life/features/disciplines/domain/entities/discipline_entity.dart';

abstract class DisciplinesRepository {
  Future<List<DisciplineEntity>> getDisciplines();
}
```

---

## 3. Use Cases

Each use case represents a single, focused business operation with an executable `call()` method. The use case receives the repository via constructor injection.

### Reference Implementation: `GetDisciplinesUseCase`
Path: `lib/features/disciplines/domain/usecases/get_disciplines_use_case.dart`

```dart
import 'package:academic_life/features/disciplines/domain/entities/discipline_entity.dart';
import 'package:academic_life/features/disciplines/domain/repository.dart';

class GetDisciplinesUseCase {
  final DisciplinesRepository repository;

  GetDisciplinesUseCase({required this.repository});

  Future<List<DisciplineEntity>> call() async {
    return repository.getDisciplines();
  }
}
```

---

## 4. Dependency Injection Registration

Use cases are registered in the feature DI module `lib/di/<feature>_di.dart`:

```dart
getIt.registerLazySingleton<GetDisciplinesUseCase>(
  () => GetDisciplinesUseCase(repository: getIt<DisciplinesRepository>()),
);
```

And initialized via `DependenciesManager.instance.init()` in `lib/di/dependecies_manager.dart`.

---

## Domain Layer Rules & Checklist

- [ ] **Zero Flutter imports**: Entities, repositories, and use cases must only use plain Dart.
- [ ] **Single Responsibility**: Each use case performs one clear business action via `call()`.
- [ ] **Contract in Domain, Implementation in Data**: `DisciplinesRepository` lives in `domain/repository.dart`; `DisciplineRepositoryImpl` lives in `data/repository_impl.dart`.
- [ ] **Constructor Injection**: Use cases receive the repository interface in their constructor.
- [ ] **No Direct Data Layer Access**: Never import models, datasources, or Dio/Drift in the domain layer.

