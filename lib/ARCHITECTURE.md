# Clean Architecture Structure

This project is organized using a feature-first Clean Architecture approach.

## Layers

- presentation: UI, state management, and user interaction.
- domain: business rules, entities, repository contracts, and use cases.
- data: models, data sources, and repository implementations.

Dependency direction:

presentation -> domain <- data

## Top-level folders

- app: application bootstrap and routing setup.
- core: shared cross-feature utilities and app-wide concerns.
- dependency_injection: service locator / DI wiring.
- features: all business features.

## First Feature: Onboarding

Path:

features/onboarding/

Sub-structure:

- data/
  - datasources/
  - models/
  - repositories/
- domain/
  - entities/
  - repositories/
  - usecases/
- presentation/
  - pages/
  - widgets/
  - manager/

## Suggested growth rule

When adding a new feature, copy the same three-layer pattern used by onboarding.
Keep shared logic in core only when it is truly reusable across features.
