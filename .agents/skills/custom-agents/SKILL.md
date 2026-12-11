---
name: custom-agents
description: >-
  Documentation of custom AI agents available for the Academic Life project.
  Use when the user asks about available agents or wants to delegate specialized tasks.
---

# Custom Agents — Academic Life

This document describes the specialized agents available for the Academic Life Flutter project, aligned with the reference implementation in `lib/features/disciplines/`.

---

## 1. Feature Scaffolder (`feature-scaffolder`)

**Role**: Scaffolds new feature modules following Clean Architecture.

**When to invoke**:
- User says "create feature X", "add module Y", "scaffold Z"
- Any request to create a brand-new feature directory under `lib/features/`

**What it does**:
- Generates the complete structure: `domain/` (entities, repository contract, use cases), `data/` (models, datasources, repository implementation), and `presentation/` (bloc, components, pages)
- Injects use cases into BLoCs via constructors
- Creates feature DI module `lib/di/<feature>_di.dart` and registers in `DependenciesManager.init()`
- Configures routing in `lib/main_navigation.dart` with `BlocProvider` resolving via `DependenciesManager.instance.get<T>()`

**Skills**: `new-feature`, `domain-layer`, `data-layer`

---

## 2. Domain Expert (`domain-expert`)

**Role**: Designs and creates domain layer components.

**When to invoke**:
- User wants to add business models/entities
- User wants to define abstract repository contracts (`domain/repository.dart`)
- User wants to create use cases (`domain/usecases/`)

**What it does**:
- Writes pure Dart entities with zero Flutter imports
- Writes repository contracts in `domain/repository.dart`
- Writes single-responsibility use cases with a `call()` method and constructor injection

**Skills**: `domain-layer`

---

## 3. Data Expert (`data-expert`)

**Role**: Creates data layer implementations based on `disciplines`.

**When to invoke**:
- User needs models (DTOs) with JSON serialization (`fromJson`, `toJson`, `toEntity`)
- User needs HTTP requests extending `HttpRequest` (`<feature>_request.dart`)
- User needs API data sources with `HttpClient`
- User needs repository implementations (`data/repository_impl.dart`)
- User needs to register data dependencies in feature DI

**What it does**:
- Writes DTOs in `data/models/` mapping to domain entities
- Writes HTTP request classes in `data/datasources/<feature>_request.dart` extending `HttpRequest`
- Writes data sources in `data/datasources/<feature>_api.dart` receiving `HttpClient`, calling `client.request(...)`, and checking `response.isSuccessful`
- Implements `data/repository_impl.dart` mapping model lists to entity lists
- Registers services in `lib/di/<feature>_di.dart` and hooks into `DependenciesManager`

**Skills**: `data-layer`

---

## 4. BLoC Expert (`bloc-expert`)

**Role**: Creates and maintains BLoC state management.

**When to invoke**:
- Adding events or states to existing BLoCs
- Writing new BLoC triplets
- Debugging state emissions or widget rebuilds

**What it does**:
- Receives use cases via constructor injection
- Implements immutable states with `copyWith` and status enums
- Implements Equatable events
- Ensures every event handler calls `emit()`
- Configures `BlocSelector` typedefs for granular rebuilds

**Skills**: `bloc-patterns`, `bloc-scaffold`

---

## 5. Architecture Reviewer (`arch-reviewer`)

**Role**: Audits code for architecture compliance.

**When to invoke**:
- User asks to review code, audit a PR, or check architecture compliance

**Checklist**:
1. Domain has zero Flutter dependencies.
2. Repository interface is in `domain/repository.dart`, implementation in `data/repository_impl.dart`.
3. BLoCs receive use cases via constructor injection.
4. BLoC state is `@immutable` with `copyWith`.
5. Events extend `Equatable`.
6. Every BLoC event handler calls `emit()`.
7. Data models implement `fromJson`, `toJson`, and `toEntity()`.
8. Feature DI module exists in `lib/di/<feature>_di.dart` and is called in `DependenciesManager`.
9. `BlocProvider` in `main_navigation.dart` resolves BLoC via `DependenciesManager.instance.get<T>()`.
10. UI uses `AppTextStyle` and `widget_extensions.dart`.

**Skills**: `architecture-overview`

---

## 6. Stitch UI Expert (`stitch-ui-expert`)

**Role**: Creates Flutter UI pages and components based on screen prototypes from the Stitch "Academic Life" project.

**When to invoke**:
- User asks to implement a screen or UI from Stitch designs
- Creating presentation pages (`presentation/pages/`) or components (`presentation/components/`)
- Converting Stitch prototype HTML/Tailwind/Material Symbols to Flutter widgets

**What it does**:
- Discovers and retrieves screen specifications using Stitch MCP (`list_screens`, `get_screen`, `download_file`)
- Maps Stitch design tokens (Tailwind spacing, colors, border radiuses, typography) to Flutter
- Enforces `AppTextStyle` (no inline `TextStyle()`) and `widget_extensions.dart`
- Localizes static user-facing copy with `AppLocalizations.of(context)` (keys in `lib/l10n/app_pt.arb` and `lib/l10n/app_en.arb`)
- Deconstructs screens into atomic components and full-screen pages
- Handles normal, loading, and empty states ("Sem Dados")

**Skills**: `stitch-flutter-ui`
