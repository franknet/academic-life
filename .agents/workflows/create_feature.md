---
name: create_feature
description: Workflow action to scaffold a new feature following Clean Architecture, BLoC, and project conventions.
---

# Workflow: Create New Feature

Run this workflow whenever adding a new feature or module to the Academic Life project.

## Step 1: Gather Requirements
- Feature Name (singular, e.g., `attendance`)
- Entity model properties & relations
- Persistence needs (Drift local DB, Dio HTTP REST, or both)
- Navigation screens required

## Step 2: Generate Layers (In Order)
1. **Domain**:
   - `lib/features/<name>/domain/entities/<name>_entity.dart`
   - `lib/features/<name>/domain/repository.dart`
   - `lib/features/<name>/domain/usecases/`
2. **Data**:
   - `lib/features/<name>/data/models/<name>_model.dart`
   - `lib/features/<name>/data/datasources/<name>_api.dart`
   - `lib/features/<name>/data/repository_impl.dart`
3. **Presentation**:
   - `lib/features/<name>/presentation/bloc/<name>/<name>_{event,state,bloc,selectors}.dart` (BLoCs receive use cases via constructor injection)
   - `lib/features/<name>/presentation/components/`
   - `lib/features/<name>/presentation/pages/`

## Step 3: Registration
- Create feature DI module in `lib/di/<name>_di.dart`
- Register `<Name>DI.register(_getIt)` in `DependenciesManager.init()` (`lib/di/dependecies_manager.dart`)
- Add route to `MainNavigation` and `mainRouter` in `lib/main_navigation.dart` with `BlocProvider` resolving via `DependenciesManager.instance.get<<Name>Bloc>()`

## Step 4: Verification
- Run `flutter analyze`

