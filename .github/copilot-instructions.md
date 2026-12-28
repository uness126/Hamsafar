# Copilot Instructions — Hamsafar

## Source of truth and current direction
- Read the active GitHub Issue and its acceptance criteria before changing anything.
- The target client is **Android Native using Kotlin and Jetpack Compose**. Flutter/Dart is the legacy implementation being migrated under Issue #20.
- Do not add new Flutter/Dart code, packages, workflows, or feature work. Do not remove legacy Flutter files until Issue #20 explicitly verifies feature parity and approves their removal.
- Preserve the product scope: Persian road-trip planning in Iran.
- Preserve the agreed architecture: Presentation, Domain, Data, Core. Keep Domain independent of Android, Compose, network and persistence frameworks.
- No custom backend or server-side database. The Android app calls approved third-party providers directly. Keep user trip data local unless a separately approved issue changes this decision.

## Required issue lifecycle
For every executable Issue:
1. Before implementation begins, move it to **In progress**. Planning/review alone does not count as implementation.
2. As each acceptance criterion or checklist item is implemented **and verified**, update that exact item to `[x]`. Leave incomplete or unverified items as `[ ]`.
3. If blocked, keep the Issue open/In progress, document the blocker and remaining work in an Issue comment, and do not mark it Done.
4. Only when every acceptance criterion is complete and verified, mark all corresponding checklist items `[x]`, report test evidence, and close the Issue as **completed**.
5. A PR, code written, or successful compilation alone does not mean the Issue is complete.
6. If GitHub Projects is used, synchronize the project Status with the Issue's actual lifecycle; do not claim synchronization unless verified.
7. Never check a box or close an Issue merely to make progress appear better.

## Architecture and implementation
- Presentation: Jetpack Compose screens and AndroidX ViewModels; keep UI state and side effects explicit.
- Domain: Kotlin models, repository interfaces and use cases only where they add meaningful domain orchestration. No Android imports.
- Data: repository implementations, remote DTOs/API clients and local persistence adapters.
- Core: shared result/error types, configuration and genuinely cross-cutting utilities.
- Keep dependencies flowing inward: Presentation -> Domain; Data implements Domain contracts; Domain must not depend on outer layers.
- Prefer AndroidX and Kotlin standard libraries. Add dependencies only when justified; record the reason.
- Keep navigation, state handling and dependency injection consistent; avoid introducing multiple competing frameworks.
- Use coroutines/Flow for asynchronous work where appropriate. Handle cancellation and lifecycle correctly.
- Use Gradle version catalogs or centralized dependency management when the project establishes them. Do not invent incompatible versions; verify the Android Gradle Plugin, Kotlin, Gradle and JDK compatibility.
- Keep API keys, tokens, signing keys and other secrets out of source, APK assets, BuildConfig values shipped in the APK, public Remote Config, logs and documentation. A value embedded in an APK is not secret.
- Remote JSON may contain public configuration only. Use HTTPS, schema/version validation, bounded caching, safe defaults and offline behavior.

## Product and data integrity
- Persian is the primary language and RTL is the default UI direction.
- Clearly label sample/demo data. Never present mock routes, sample weather, static POIs or placeholder responses as live data.
- For routing, use actual road-network geometry from the selected provider; never substitute a straight line and call it a route.
- For POIs, use real provider results near the calculated route and document attribution/licensing.
- For weather, match coordinates and travel date to the provider forecast horizon. If unavailable, say so; do not relabel historical/average data as a forecast.
- Keep trip persistence local unless an approved Issue explicitly changes scope. Do not introduce accounts, cloud sync or a backend by assumption.
- Validate external responses and handle loading, empty, error, offline, timeout, retry and rate-limit states.

## Workflow before coding
1. Read the Issue, acceptance criteria, dependencies and related comments.
2. Inspect the current branch, working tree, existing implementation, tests and CI workflow.
3. Identify the smallest in-scope change. Do not perform unrelated refactors.
4. For migration work, preserve a feature inventory and map Flutter behavior to its Kotlin/Compose equivalent before deleting legacy files.
5. Update the Issue to In progress when implementation starts.

## Testing and quality
- Use the repository's actual Gradle wrapper and documented JDK/SDK versions.
- Run relevant checks when the environment supports them, typically:
  - `./gradlew test`
  - `./gradlew lint` (if configured)
  - `./gradlew assembleDebug` or the task required by the Issue
  - relevant instrumented/UI tests only when an emulator/device is available.
- Do not claim a command passed unless it was actually executed and its result observed.
- If the required SDK, emulator, credentials or network access is unavailable, report the exact validation as Not run/Blocked.
- Use deterministic unit tests with fakes/mocks; routine tests must not consume paid third-party API quota.
- Never delete, skip or weaken tests merely to get a green build.
- Verify RTL, accessibility semantics, text scaling, common Android screen sizes and lifecycle behavior where relevant.

## Scope and Git discipline
- Work only on the branch/Issue requested. Do not commit directly to `main`.
- Do not merge a PR or bypass required review/approval.
- Do not close unrelated Issues, alter product requirements or add backend infrastructure.
- Inspect existing workflows before editing CI; update the Flutter workflow to Gradle only as part of the Kotlin migration, avoiding duplicate workflows.
- Do not remove Flutter/Dart files until Kotlin feature parity, tests and build are verified under Issue #20.

## Final report required for each Issue
Report:
1. Implemented behavior and remaining work.
2. Changed files.
3. Exact commands executed and observed outcomes.
4. Tests not run and why.
5. Provider/API requirements, security considerations and known limitations.
6. Each acceptance criterion as verified or still open.
7. Whether the Issue lifecycle was updated. Only mark Done when all criteria are genuinely complete.
