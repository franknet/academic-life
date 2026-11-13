---
name: bloc-scaffold
description: >-
  Use this skill when the user asks to create a new BLoC, add events or states
  to an existing BLoC, or refactor BLoC state management in the Academic Life
  app. Ensures the correct triplet structure, immutability, and Equatable usage.
---

# BLoC Scaffolding — Academic Life

Create and maintain BLoC modules following the project's strict conventions.

## File Structure

Every BLoC scope produces a directory under `presentation/bloc/<scope>/`:

```
presentation/bloc/<scope>/
├── <scope>_event.dart       # All events for this BLoC
├── <scope>_state.dart       # State class with copyWith
├── <scope>_bloc.dart        # Bloc class with event handlers
└── <scope>_selectors.dart   # (Optional) BlocSelector type aliases
```

## Templates

### Events (`<scope>_event.dart`)

```dart
import 'package:equatable/equatable.dart';

abstract class <Scope>Event extends Equatable {
  @override
  List<Object?> get props => [];
}

class <Scope>FetchEvent extends <Scope>Event {}

class <Scope>CreateEvent extends <Scope>Event {
  final String name;
  <Scope>CreateEvent({required this.name});

  @override
  List<Object?> get props => [name];
}
```

**Rules:**
- Abstract base extends `Equatable`.
- Every concrete event overrides `props` with its fields.
- Event names: `<Scope><Action>Event`.

### State (`<scope>_state.dart`)

```dart
import 'package:flutter/foundation.dart';
import 'package:equatable/equatable.dart';

enum <Scope>Status { initial, loading, loaded, error }

@immutable
class <Scope>State extends Equatable {
  final <Scope>Status status;
  final List<EntityType> items;
  final String? errorMessage;

  const <Scope>State({
    this.status = <Scope>Status.initial,
    this.items = const [],
    this.errorMessage,
  });

  <Scope>State copyWith({
    <Scope>Status? status,
    List<EntityType>? items,
    String? errorMessage,
  }) {
    return <Scope>State(
      status: status ?? this.status,
      items: items ?? this.items,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, items, errorMessage];
}
```

**Rules:**
- Annotate `@immutable`.
- Extend `Equatable` and override `props`.
- Provide `copyWith` — every field must be overridable.
- Use a status enum (initial, loading, loaded, error) instead of subclasses.
- Default constructor for initial state.

### BLoC (`<scope>_bloc.dart`)

```dart
import 'package:flutter_bloc/flutter_bloc.dart';
import '<scope>_event.dart';
import '<scope>_state.dart';

class <Scope>Bloc extends Bloc<<Scope>Event, <Scope>State> {
  final GetItemsUseCase _getItems;

  <Scope>Bloc({required GetItemsUseCase getItems})
      : _getItems = getItems,
        super(const <Scope>State()) {
    on<<Scope>FetchEvent>(_onFetch);
    on<<Scope>CreateEvent>(_onCreate);
  }

  Future<void> _onFetch(
    <Scope>FetchEvent event,
    Emitter<<Scope>State> emit,
  ) async {
    emit(state.copyWith(status: <Scope>Status.loading));

    final result = await _getItems();
    result.fold(
      (failure) => emit(state.copyWith(
        status: <Scope>Status.error,
        errorMessage: failure.message,
      )),
      (items) => emit(state.copyWith(
        status: <Scope>Status.loaded,
        items: items,
      )),
    );
  }

  Future<void> _onCreate(
    <Scope>CreateEvent event,
    Emitter<<Scope>State> emit,
  ) async {
    // ... always emit at the end
  }
}
```

**Rules:**
- Receive use cases via constructor (injected by get_it).
- **Every handler MUST call `emit()`** — a handler that doesn't emit is a bug.
- Use `result.fold()` from dartz to handle Either results.
- Never mutate `state.items` directly. Always create a new list: `[...state.items, newItem]`.
- Never call `state.someField = x`. Always use `state.copyWith(someField: x)`.

### Selectors (`<scope>_selectors.dart`) — Optional

```dart
import 'package:flutter_bloc/flutter_bloc.dart';
import '<scope>_bloc.dart';
import '<scope>_state.dart';

typedef <Scope>BlocItemsSelector =
    BlocSelector<<Scope>Bloc, <Scope>State, List<EntityType>>;

typedef <Scope>BlocStatusSelector =
    BlocSelector<<Scope>Bloc, <Scope>State, <Scope>Status>;
```

Use selectors in pages to rebuild only the widgets that depend on a specific slice of state.

## Common Mistakes to Avoid

| Mistake | Fix |
|---------|-----|
| Mutating `state.items.add(x)` | `emit(state.copyWith(items: [...state.items, x]))` |
| Handler with no `emit()` | Every handler must emit at least one state |
| Forgetting `@immutable` | Always annotate the state class |
| Not extending `Equatable` | Events and states must extend it |
| Creating BLoC inside widget | Create in `BlocProvider` at route level via get_it |
