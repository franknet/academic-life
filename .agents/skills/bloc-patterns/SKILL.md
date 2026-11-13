---
name: bloc-patterns
description: >-
  BLoC pattern reference and best practices for the Academic Life project.
  Use when creating or debugging BLoC classes, state management, or event handling.
---

# BLoC Architecture & Best Practices — Academic Life

This skill outlines the strict rules and design patterns for state management using `flutter_bloc` in the Academic Life application.

## Strict Rules

1. **BLoC Triplet**: Every BLoC scope consists of 3 mandatory files (plus optional selectors):
   - `<scope>_event.dart`
   - `<scope>_state.dart`
   - `<scope>_bloc.dart`
   - `<scope>_selectors.dart` (optional, for fine-grained rebuilds)
2. **Constructor Injection for Use Cases**:
   - BLoCs **must receive use cases through constructor injection**:
     ```dart
     class DisciplinesBloc extends Bloc<DisciplinesEvent, DisciplinesState> {
       final GetDisciplinesUseCase useCase;
       DisciplinesBloc({required this.useCase}) : super(DisciplinesInitialState());
     }
     ```
3. **Immutability**:
   - Every State class MUST be annotated with `@immutable`.
   - Never mutate collections in-place (e.g. `list.removeWhere(...)` or `list.add(...)`). Always create a new collection instance (e.g. `[...state.items, newItem]`).
   - Every State class MUST implement a `copyWith` method.
4. **Equatable**:
   - Both Events and States MUST extend `Equatable` and override `props`.
5. **Guaranteed Emission**:
   - Every `on<Event>` handler MUST call `emit()`. A handler that executes without emitting a state is considered a bug.
6. **Route-Level Injection via DependenciesManager**:
   - `BlocProvider` wraps the screen widget in `main_navigation.dart` within the `GoRoute.builder`, NEVER inside the Widget tree of the page.
   - Resolve BLoC instances using `DependenciesManager.instance.get<T>()`:
     ```dart
     GoRoute(
       path: MainNavigation.disciplines,
       builder: (context, state) => BlocProvider(
         create: (context) => DependenciesManager.instance.get<DisciplinesBloc>(),
         child: const DisciplinesPage(),
       ),
     )
     ```
7. **Side Effects vs UI Building**:
   - Navigation and SnackBars belong in `BlocListener`.
   - UI rendering belongs in `BlocBuilder` or `BlocSelector`.
   - If both are required, use `BlocConsumer`.

## Status Enum Standard

Use an enum within the state rather than multiple subclasses to avoid losing form field inputs:

```dart
enum DisciplinePageStatus { initial, loading, loaded, update, error }
```

## Selectors Pattern (`<scope>_selectors.dart`)

```dart
typedef DisciplineBlocGradesSelector =
    BlocSelector<DisciplineBloc, DisciplinePageState, List<GradeEntity>>;

typedef DisciplineBlocTextSelector =
    BlocSelector<DisciplineBloc, DisciplinePageState, String>;
```
