# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Commands

- `dart run build_runner build` — regenerate `*.g.dart` / `*.freezed.dart` after touching any `@riverpod`, `@freezed`, `@JsonSerializable`, drift table/DAO/database file. Use `watch` during development.
- Generated files **are committed**: always regenerate and include them in the same commit as the source change.
- API URL is set at build time: `flutter run --dart-define=API_BASE_URL=...` (see `lib/config/env.dart`).

## Architecture

MVVM following the Flutter app-architecture case study (layer-first: `lib/data`, `lib/domain`, `lib/ui/<feature>/{view_models,widgets}`), with these deviations:

- **Riverpod with codegen only** (`@riverpod` / `@Riverpod(keepAlive: true)`), never hand-written providers. It is both DI and the ViewModel mechanism (`Notifier`/`AsyncNotifier`); there is no `Command` class and no `ChangeNotifier`.
- **Offline-first: drift is the source of truth.** ViewModels read via repositories that expose drift `Stream`s; writes go to the local DB first and sync to the API in the background. UI never calls `ApiClient` or awaits the network to render.
- Layering: widgets → ViewModels → repositories (`lib/data/repositories`) → services (drift DAOs in `data/services/local/daos`, `ApiClient` in `data/services/remote`, secure storage (the session token) in `data/services/secure`). Repositories map drift rows / DTOs to freezed domain models in `lib/domain/models`; drift and JSON types never reach `lib/ui`.
- Repositories return `Result<T>` (`lib/utils/result.dart`) instead of throwing.
- New drift tables/DAOs must be registered in `@DriftDatabase(tables:, daos:)` in `app_database.dart`; schema changes require bumping `schemaVersion` and adding a migration step.
- Each provider is declared in the same file as the class it provides (e.g. `repositorioAuthProvider` in `repositorio_auth.dart`); there is no central providers file. Routes in `lib/routing/` (paths as constants in `routes.dart`).
- Logging: `Logger` (`lib/utils/logger.dart`) prints one JSON line per log with the `traceId`/`spanId` of the current `Traza` (`lib/utils/traza.dart`, kept in the `Zone`). `InterceptorTraza` sends it to the backend as the W3C `traceparent` header (a new one per request if there is none), so the backend logs the same `traceId`. Wrap an operation that should share one id across its logs and requests in `Traza.nueva().ejecutar(...)` (e.g. each event sent by `SincronizadorEventos`).
- Tests that touch the DB use `createTestDatabase()` from `test/testing/test_database.dart` and override `appDatabaseProvider`.

## Theme

- Never hardcode colors, radii or spacing in widgets: use `Theme.of(context).colorScheme`, `AppStatusColors` (success/warning via `Theme.of(context).extension<AppStatusColors>()!`) and `Dimens`.
- The theme mirrors the web frontend's Mantine theme (gub.uy palette, Open Sans body, Sora headings, 4px radius). Keep deviations from Material 3 defaults minimal.
- Fonts are bundled in `assets/fonts/` (offline-first), don't use `google_fonts`.

## Conventions

- **Everything in Spanish**: UI strings, identifiers (classes, methods, variables, files) and comments. Some initial scaffolding is still in English; new code is Spanish.
- User-facing copy addresses the user formally (*usted*: "Ingrese", "Intente de nuevo", "su cuenta"), never voseo or tuteo ("Ingresá", "tu cuenta").
- Conventional Commits (`feat:`, `fix:`, `chore:`, …).
- Work on feature branches, merged into `develop` via GitLab merge requests (remote: `gitlab.fing.edu.uy`).
