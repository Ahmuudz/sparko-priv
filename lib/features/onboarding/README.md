# Onboarding Feature

This is the first feature module in the Clean Architecture setup.

## Purpose

Handle user introduction flow, first-time guidance, and initial app entry decisions.

## Layer responsibilities

- presentation: screens, UI widgets, and state flow for onboarding steps.
- domain: onboarding business rules and use cases.
- data: local/remote data handling and repository implementation.

## Naming guidance

- entities represent business concepts.
- models represent serializable data structures.
- usecases represent one action per class/function.
- repositories in domain are abstract contracts.
- repositories in data are concrete implementations.
