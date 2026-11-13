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
- Registers all dependencies in `lib/di/dependecies_manager.dart`
- Configures routing in `lib/main_navigation.dart` with `BlocProvider` at route level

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
- User needs API data sources with `HttpClient`
- User needs repository implementations (`data/repository_impl.dart`)
- User needs to register data dependencies in `DependenciesManager`

**What it does**:
- Writes DTOs in `data/models/` mapping to domain entities
- Writes data sources in `data/datasources/<feature>_api.dart` receiving `HttpClient`
- Implements `data/repository_impl.dart` mapping model lists to entity lists
- Registers services in `lib/di/dependecies_manager.dart`

**Skills**: `data-layer`

---

## 4. BLoC Expert (`bloc-expert`)

**Role**: Creates and maintains BLoC state management.

**When to invoke**:
- Adding events or states to existing BLoCs
- Writing new BLoC triplets
- Debugging state emissions or widget rebuilds

**What it does**:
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
3. BLoC state is `@immutable` with `copyWith`.
4. Events extend `Equatable`.
5. Every BLoC event handler calls `emit()`.
6. Data models implement `fromJson`, `toJson`, and `toEntity()`.
7. Dependencies are registered in `DependenciesManager`.
8. UI uses `AppTextStyle` and `widget_extensions.dart`.

**Skills**: `architecture-overview`
