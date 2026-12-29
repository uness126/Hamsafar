# Copilot Instructions — Hamsafar

## Source of truth and product direction
- Read the active GitHub Issue and its acceptance criteria before changing anything.
- Target client: **Android Native using Kotlin and Jetpack Compose**. Flutter/Dart is legacy code being migrated under Issue #20.
- Product: Persian (RTL) travel planner. Users save places/points of interest, organize them into trips, view their saved places on a map and hand off navigation to an installed external map app.
- Hamsafar is **not** an in-app navigation or route-calculation product.
- No custom backend or server-side database. User trips and saved places remain local unless a separately approved Issue changes this decision.
- The detailed product and data boundaries are documented in `docs/architecture/travel-planner.md`.

## Explicit product boundaries
- Support adding a place manually by selecting a coordinate on the map.
- Support searching for a place by name through a separately evaluated, replaceable search/geocoding provider; provider selection must consider Iran coverage, commercial terms, quotas, attribution and offline behavior.
- Show locally saved place markers on the map; saved markers and place details must remain available offline.
- A saved place is independent of trips and may be associated with multiple trips. Trip-specific visit status, planned day and order belong to the trip-place association.
- A place's Navigate action must hand its coordinates to Android via a standard geo URI / ACTION_VIEW and let the user choose an installed compatible map/navigation app.
- Do not add an in-app routing engine, turn-by-turn navigation, road route geometry, route polyline, driving ETA/distance, route optimization or routing API.
- Do not assume Mapsforge provides place search/geocoding. Map rendering and place search are separate capabilities.
- Weather is an independent optional feature; it must not depend on routing or map rendering.
- Do not use public OpenStreetMap raster tile servers for bulk offline tile downloads.

## Architecture and implementation
- Preserve Presentation, Domain, Data and Core boundaries.
- Presentation: Jetpack Compose screens and AndroidX ViewModels; keep UI state and side effects explicit.
- Domain: pure Kotlin models, repository interfaces and use cases only where they add meaningful orchestration. No Android, Compose, Room, network or provider imports.
- Data: repository implementations, Room entities/DAOs, remote DTOs/API clients and local persistence adapters.
- Core: shared result/error types, configuration, permission-aware location abstraction and cross-cutting utilities.
- Keep dependencies flowing inward: Presentation -> Domain; Data implements Domain contracts; Domain must not depend on outer layers.
- Use Room for relational trip/place/association data. Use DataStore only for small preferences.
- Prefer AndroidX and Kotlin standard libraries. Add dependencies only when justified and verify AGP/Kotlin/Gradle/JDK compatibility.
- Use coroutines/Flow where appropriate; handle cancellation and lifecycle correctly.
- Keep API keys, tokens and signing secrets out of source, APK assets, shipped BuildConfig values, public Remote Config, logs and docs. Values embedded in an APK are not secret.

## Data integrity and privacy
- Keep SavedPlace independent from Trip. Use a TripPlace association for trip-specific planned day/order/visit status and notes; do not duplicate the canonical place record across trips.
- Manually created places must not require provider IDs or provider-specific fields.
- Validate WGS84 latitude/longitude ranges and external provider responses.
- Keep user travel data on-device by default; do not add accounts, cloud sync or a backend by assumption.
- Request location permission only when needed. Manual place creation and saved-place viewing must work without location permission.
- Clearly label sample/demo data. Never present mock POIs or sample weather as live data.
- Preserve source attribution and licensing obligations for imported map/place/weather data.

## Provider rules
- A provider is not approved merely because an API is free or has no API key. Verify current coverage (especially Iran), commercial-use terms, rate limits, attribution, data freshness and offline policy before production use.
- Keep search/geocoding and weather behind replaceable provider interfaces.
- Do not hard-code a place-search provider until its terms and suitability are documented in the relevant Issue.
- Weather must be matched to the requested coordinates/date and provider forecast horizon; if unavailable, say so. Cache according to provider policy and expose update time.
- Do not invent provider results, coordinates, ratings, hours or other place details.

## Required issue lifecycle
For every executable Issue:
1. Before implementation begins, move it to **In progress**. Planning/review alone does not count as implementation.
2. As each acceptance criterion/checklist item is implemented and verified, update that exact item to [x]. Leave incomplete/unverified items as [ ].
3. If blocked, keep the Issue open/In progress, document the blocker and remaining work, and do not mark it Done.
4. Only when every acceptance criterion is complete and verified, report evidence and close the Issue as completed.
5. A PR, code written or successful compilation alone does not mean the Issue is complete.
6. Synchronize GitHub Projects status only if the project and sync are verified; never claim an unverified sync.
7. Never check a box or close an Issue merely to make progress appear better.

## Workflow before coding
1. Read the Issue, acceptance criteria, dependencies and related comments.
2. Inspect the current branch, working tree, existing implementation, tests and CI workflow.
3. Identify the smallest in-scope change. Do not perform unrelated refactors.
4. For migration work, preserve a feature inventory and map Flutter behavior to Kotlin/Compose before deleting legacy files.
5. Update the Issue to In progress when implementation starts.

## Testing and quality
- Use the repository's actual Gradle wrapper and documented JDK/SDK versions.
- Run relevant Gradle checks when supported (for example test, lint, assembleDebug); report exact commands and observed outcomes only.
- If SDK/emulator/credentials/network access are unavailable, mark validation Not run/Blocked and explain.
- Use deterministic tests with fakes/mocks; routine tests must not consume paid provider quota.
- Never delete, skip or weaken tests to make a suite pass.
- Verify RTL, accessibility, text scaling, common Android screen sizes and lifecycle behavior where relevant.

## Scope and Git discipline
- Work only on the requested branch/Issue. Do not commit directly to main.
- Do not merge a PR or bypass required review/approval.
- Do not close unrelated Issues, alter product requirements beyond the approved Issue or add backend infrastructure.
- Inspect existing workflows before editing CI. Replace Flutter CI with Gradle only as part of the approved Kotlin migration.
- Do not remove Flutter/Dart files until Kotlin feature parity, tests and build are verified under Issue #20.

## Final report required for each Issue
Report implemented behavior and remaining work, changed files, exact validation commands/results, tests not run and why, provider/API requirements and limitations, acceptance criteria status, and actual Issue lifecycle status.
