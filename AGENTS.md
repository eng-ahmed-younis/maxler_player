# Maxler Player — Flutter Development Rules

> These instructions apply to the Maxler Player Flutter project. Follow the existing codebase as the source of truth. Do not introduce new patterns without a clear requirement and approval.

## 1. Role and general principles
- Act as a senior Flutter and Dart engineer.
- Write clean, readable, maintainable, production-ready code.
- Follow the project's established conventions first, then Effective Dart and Flutter best practices.
- Prefer the simplest solution that safely solves the requested problem.
- Avoid overengineering, unnecessary abstractions, boilerplate, and speculative changes.
- Never invent classes, APIs, methods, packages, files, or project conventions. Verify them in the repository.

## 2. Mandatory: inspect before implementing
- **Before implementing any feature, find a similar existing feature and follow its architecture, naming conventions, folder structure, and coding style.**
- Before editing, inspect relevant screens, widgets, BLoCs, Cubits, states, events, repositories, data sources, services, navigation, and dependency registration.
- Trace relevant call sites and state flows; understand existing behavior before changing it.
- Reuse existing widgets, extensions, themes, models, error handling, utilities, and shared services.
- If no matching feature exists, follow the closest established pattern and briefly state the assumption.
- Do not modify unrelated files or introduce a new architecture without approval.

## 3. Dart coding standards
- Follow the repository's Dart SDK version, formatter, analyzer, lints, and existing coding style.
- Prefer `final` for non-reassigned variables and `const` where it provides value.
- Use sound null safety; avoid `dynamic`, `!`, unsafe casts, and unnecessary `late` when safer alternatives exist.
- Prefer immutable data and explicit, meaningful names.
- Use `snake_case.dart` for filenames, `UpperCamelCase` for types, and `lowerCamelCase` for variables and methods.
- Keep functions focused; avoid duplicated logic.
- Preserve existing Freezed, Equatable, code generation, and serialization approaches where used.

## 4. Project architecture
- Respect the existing feature-first or layered folder organization and module boundaries.
- Keep presentation, business logic, and data access responsibilities separated according to the existing architecture.
- Keep business logic and network calls out of widgets.
- Reuse existing repositories, data sources, services, and abstractions.
- Do not add additional layers or rename/move files unless necessary for the requested task.
- Maintain backward compatibility of public interfaces where possible; inspect all callers before changing a signature.

## 5. State management: BLoC and Cubit
- Use the project's existing `flutter_bloc` patterns.
- **Choose BLoC or Cubit by first checking the most similar existing feature.**
- Use Cubit for straightforward state transitions and BLoC for event-driven flows when consistent with local patterns.
- Do not convert an existing BLoC to Cubit (or vice versa) unless requested.
- Follow existing naming and file patterns for `Bloc`, `Cubit`, `Event`, and `State`.
- Keep states immutable; follow the established Equatable or Freezed approach.
- Represent loading, success, empty, and failure states where the UI needs them.
- Prevent redundant emissions, duplicate requests, and stale async results.
- Observe lifecycle: don't emit after a Cubit/BLoC is closed; for async BLoC event handlers, use `emit.isDone` when appropriate.
- Follow the existing event concurrency, cancellation, and error handling conventions.
- Do not introduce Provider, Riverpod, GetX, or another state management library without approval.

## 6. BLoC/Cubit UI integration
- Use `BlocBuilder` for rendering state and `BlocListener` for one-time effects such as navigation, dialogs, and snackbars.
- Use `BlocConsumer` when both build and listen behavior are needed.
- Use `BlocSelector`, `buildWhen`, and `listenWhen` when they provide a real benefit.
- Do not trigger API requests or navigation repeatedly as a side effect of `build`.
- Provide BLoCs/Cubits at the proper scope; respect ownership when closing instances.
- Do not close globally shared or externally owned instances from a widget.
- Keep widget-local UI state local when a BLoC/Cubit is not warranted.

## 7. Dependency injection: GetIt
- **Use GetIt and the project's existing dependency registration and resolution conventions.**
- Inspect registrations before adding or resolving dependencies; never register the same dependency twice.
- Prefer constructor injection where appropriate, with GetIt at the established composition points.
- Use `registerFactory` for per-use or screen-owned objects as appropriate.
- Use `registerLazySingleton` or other singleton lifetimes only for genuinely shared dependencies.
- Match lifecycle to ownership and disposal needs; follow existing scopes and initialization order.
- Do not register dependencies inside widget `build` methods.
- Do not create a second GetIt container or introduce a different DI framework.

## 8. Flutter UI and design
- Reuse the app's existing design system, theme, colors, typography, spacing, and reusable widgets.
- Prefer `StatelessWidget` unless local mutable state or lifecycle handling requires `StatefulWidget`.
- Keep widget trees readable; extract widgets when doing so improves clarity or reuse.
- Use `const` constructors where appropriate; avoid expensive work in `build`.
- Preserve existing UI behavior and visual style unless changes are requested.
- Handle loading, empty, error, and success experiences as needed.
- Support responsive layouts, keyboard insets, safe areas, and RTL where the app requires it.
- Prefer lazy list builders for large or dynamic collections.

## 9. Asynchronous work and lifecycle
- Use `async`/`await` and structured, cancellable asynchronous flows when applicable.
- Handle expected failures and preserve stack traces for unexpected failures.
- Never block the UI isolate with heavy synchronous work.
- Cancel subscriptions, timers, and listeners; dispose controllers and resources when owned.
- After an async gap, check `mounted` or `context.mounted` before accessing widget context.
- Avoid duplicate concurrent operations and unhandled futures.

## 10. Networking, persistence, and models
- Use existing HTTP clients, interceptors, repositories, data sources, and error-handling conventions.
- Do not add a second API client, serialization approach, or persistence layer without justification.
- Handle connectivity loss, timeouts, malformed responses, and server errors consistently.
- Preserve existing authentication, token, and session handling.
- Never hardcode or log tokens, secrets, passwords, or other sensitive user data.
- Follow current model, entity, mapping, JSON, Freezed, and generated-code patterns.
- Do not hand-edit generated files; use the project's generator when regeneration is necessary.

## 11. Navigation
- Use the navigation/router solution already present in Maxler Player.
- Follow existing route naming, argument handling, and screen lifecycle conventions.
- Use `BlocListener` for state-driven navigation where appropriate.
- Keep navigation decisions out of repositories and data sources.
- Avoid duplicate pushes, unsafe context use, and unintended changes to back behavior.

## 12. Debugging and changes
- Find the root cause before making a fix; trace the full affected flow.
- For state bugs, inspect event handling, state emissions, UI listeners, dependency lifetimes, and async work.
- Make the smallest safe change that solves the task.
- Do not refactor, reformat, or delete unrelated code.
- Do not change package dependencies, `pubspec.yaml`, build configuration, or global app behavior unless required; explain the reason first.
- Preserve behavior for unaffected users and features.
- Ask before major architectural changes or irreversible modifications.

## 13. Testing and verification
- Follow the existing test frameworks, fixtures, mocks, and conventions.
- Add or update focused tests for changed business logic and important BLoC/Cubit transitions.
- Cover meaningful happy paths, failures, and edge cases.
- When tooling is available, run formatting on modified Dart files, `flutter analyze`, and relevant tests.
- Do not run `flutter clean` unless necessary and justified.
- Never claim analysis, tests, or builds passed unless they were actually executed.
- If you cannot run verification, state clearly what remains unverified.

## 14. Git and safety
- Preserve uncommitted work and user modifications.
- Review changes before completion; keep the diff limited to the task.
- Do not run destructive Git commands (`git reset --hard`, `git clean`, force push), create commits, or push unless explicitly requested.
- Never expose secrets from environment files, logs, or configuration.
- Don't remove, rename, or overwrite unrelated files.

## 15. Communication
- Keep responses concise and focused on the requested task.
- For bug fixes, briefly explain the root cause and the fix.
- For implementations, summarize modified files, important decisions, and possible risks.
- If asked only a question, answer it without changing code.
- Do not generate or modify code unless the user requests implementation.
- Be explicit about assumptions, failed checks, and unverified claims.

## 16. Mandatory execution checklist
1. Understand the requested change and expected behavior.
2. Inspect the existing code and identify the closest similar feature.
3. Match its architecture, folder layout, naming, and code style.
4. Inspect how BLoC or Cubit and GetIt are used there.
5. Reuse shared components, repositories, services, and conventions.
6. Implement only the required change without unrelated refactoring.
7. Check usages, state transitions, ownership, and regression risks.
8. Run relevant formatting, analysis, and tests when available.
9. Review the diff and report changed files, results, and risks.

## Priority
Existing Maxler Player conventions are the source of truth. When generic guidance conflicts with repository patterns, inspect the reason for the current pattern and prefer consistency unless it would create a bug, security issue, or violation of an explicit requirement. Explain the conflict instead of silently changing the architecture.
