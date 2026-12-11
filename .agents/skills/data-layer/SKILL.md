---
name: data-layer
description: >-
  Use this skill when creating or modifying the data layer for a feature in Academic Life,
  including models/DTOs, HTTP requests (such as DisciplinesRequest), datasources (such as DisciplinesApi with HttpClient
  or DisciplinesDatabase with Cloud Firestore), and repository implementations (such as DisciplineRepositoryImpl).
---

# Data Layer — Academic Life

This skill outlines the concrete standards and code implementations for the Data Layer, based directly on the reference implementation in `lib/features/disciplines/data/`.

## Architecture & Structure

```
lib/features/<feature>/data/
├── datasources/
│   ├── <feature>_api.dart             # e.g., disciplines_api.dart (Remote datasource via HttpClient)
│   ├── <feature>_database.dart        # e.g., disciplines_database.dart (Cloud Firestore CRUD datasource)
│   └── <feature>_request.dart         # e.g., disciplines_request.dart (HttpRequest definition)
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

## 2. HTTP Requests (`HttpRequest`)

All remote API calls must encapsulate request details within an `HttpRequest` subclass, placed in `data/datasources/<feature>_request.dart`.

### Reference Implementation: `DisciplinesRequest`
Path: `lib/features/disciplines/data/datasources/disciplines_request.dart`

```dart
import 'package:academic_life/core/networking/http_client.dart';

class DisciplinesRequest extends HttpRequest {
  DisciplinesRequest() : super(url: "/disciplines", method: HttpMethod.get);
}
```

### Request Base & Convenience Classes
From `package:academic_life/core/networking/http_client.dart`:
- `HttpRequest`: abstract base class defining `url`, `method`, `body`, `headers`, and `queryParameters`.
- `HttpMethod`: string constants `HttpMethod.get`, `HttpMethod.post`, `HttpMethod.put`, `HttpMethod.delete`, `HttpMethod.patch`, `HttpMethod.head`.
- Convenience subclasses:
  - `HttpGetRequest(url: ..., headers: ..., queryParameters: ...)`
  - `HttpPostRequest(url: ..., body: ..., headers: ..., queryParameters: ...)`
  - `HttpPutRequest(url: ..., body: ..., headers: ..., queryParameters: ...)`
  - `HttpDeleteRequest(url: ..., body: ..., headers: ..., queryParameters: ...)`
  - `HttpPatchRequest(url: ..., body: ..., headers: ..., queryParameters: ...)`

---

## 3. Data Sources (API / Cloud Firestore / Local)

Data sources handle raw communication with external APIs, Cloud Firestore, or local persistence. Remote HTTP data sources receive `HttpClient` via constructor injection and execute requests with `client.request(request)`. Cloud Firestore data sources live in `data/datasources/<feature>_database.dart` and use `cloud_firestore` (`FirebaseFirestore`).

### Reference Implementation: `DisciplinesApi`
Path: `lib/features/disciplines/data/datasources/disciplines_api.dart`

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

### HTTP Client & Response Overview
- `HttpClient`: abstract contract exposing `Future<HttpResponse<T>> request<T>(HttpRequest request)`.
- `HttpResponse<T>`:
  - `data`: decoded response payload.
  - `statusCode`: HTTP status code (e.g., 200, 404).
  - `statusMessage`: HTTP status message.
  - `headers`: Map of HTTP response headers.
  - `isSuccessful`: returns `true` if `statusCode != null && statusCode >= 200 && statusCode < 300`.

### Error Handling & `HttpException` Hierarchy
`HttpClientDio` catches network/Dio exceptions and maps them to typed `HttpException` subclasses:
- `HttpNetworkException`: No network connection / connection error.
- `HttpTimeoutException`: Connection, send, or receive timeout (`statusCode = 408`).
- `HttpUnauthorizedException`: 401 Unauthorized.
- `HttpForbiddenException`: 403 Forbidden.
- `HttpNotFoundException`: 404 Not Found.
- `HttpServerException`: 5xx server errors (`statusCode = 500`).
- `HttpException`: General HTTP exception fallback with `message`, `statusCode`, `data`, and `uri`.

### Reference Implementation: `DisciplinesDatabase` (Cloud Firestore)
Path: `lib/features/disciplines/data/datasources/disciplines_database.dart`

```dart
import 'package:academic_life/features/disciplines/data/models/discipline_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class DisciplinesDatabase {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<void> addDiscipline(DisciplineModel discipline) async {
    await _firestore.collection('disciplines').add(discipline.toJson());
  }

  Future<void> updateDiscipline(DisciplineModel discipline) async {
    await _firestore
        .collection('disciplines')
        .doc(discipline.id)
        .update(discipline.toJson());
  }

  Future<void> deleteDiscipline(String id) async {
    await _firestore.collection('disciplines').doc(id).delete();
  }

  Future<DisciplineModel> getDiscipline(String id) async {
    final snapshot = await _firestore.collection('disciplines').doc(id).get();
    return DisciplineModel.fromJson(snapshot.data()!);
  }

  Future<List<DisciplineModel>> getDisciplines() async {
    final snapshot = await _firestore.collection('disciplines').get();
    return snapshot.docs
        .map((doc) => DisciplineModel.fromJson(doc.data()))
        .toList();
  }
}
```

> **Package note:** Always import `package:cloud_firestore/cloud_firestore.dart` (not `firebase_firestore`).

---

## 4. Repository Implementation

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

## 5. Dependency Injection Registration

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
- [ ] HTTP Requests live in `data/datasources/<feature>_request.dart` and extend `HttpRequest` (or convenience classes).
- [ ] HTTP data sources live in `data/datasources/<feature>_api.dart` and receive `HttpClient` via constructor injection.
- [ ] HTTP data source methods call `client.request(...)` and verify `response.isSuccessful`.
- [ ] Cloud Firestore data sources live in `data/datasources/<feature>_database.dart` and use `package:cloud_firestore/cloud_firestore.dart` (`FirebaseFirestore`) with models (`toJson`/`fromJson`).
- [ ] Repository implementations live in `data/repository_impl.dart` and implement the domain contract.
- [ ] Domain entities are returned from repositories by calling `.toEntity()`.
- [ ] Data sources and repositories are registered in `DependenciesManager`.
