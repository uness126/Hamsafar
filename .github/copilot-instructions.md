# Copilot Instructions — Hamsafar

## 1. Product purpose

Hamsafar is a Flutter application for planning road trips in Iran. The goal is a genuinely usable travel-planning app, not a static UI demo.

The core user journey is:
1. Choose an origin, destination, departure date, and trip duration.
2. View the real road route on an interactive map of Iran.
3. Discover cities, attractions, and useful stopovers near that route.
4. Select and order stopovers.
5. View weather information for the destination and relevant places along the route, for dates where a forecast is actually available.
6. Generate and edit a practical day-by-day itinerary.
7. Save, reopen, edit, and delete trips.
8. Build, test, and distribute an installable Android APK.

The user-facing application must support Persian (Farsi) and right-to-left (RTL) layout. Do not assume that a visual prototype represents a completed feature.

## 2. How to work on issues

- Treat the GitHub Issue being worked on as the scope and acceptance contract.
- Before editing files, inspect the existing repository, current implementation, dependencies, and relevant tests. Do not assume the repository still matches an earlier description.
- Summarize a short implementation plan and identify dependencies or decisions that materially affect the design.
- Implement only the requested issue and the minimum necessary supporting changes. Do not silently expand scope or rewrite unrelated parts.
- Preserve existing working behavior unless the issue explicitly requires changing it.
- Do not mark an issue complete merely because the UI has been added. A feature is complete only when its real behavior, error states, tests, and acceptance criteria are addressed.
- If an issue depends on an unfinished issue, identify the dependency. Do not fake the missing functionality with hard-coded data.
- If a product or technical decision cannot be made safely from the repository and issue description, explain the alternatives and ask for the smallest necessary clarification instead of inventing requirements.
- Never claim that code was built, tested, or run unless the corresponding command actually succeeded. Include the command and its result in your final summary.
- Do not merge pull requests or change repository settings unless explicitly requested.

## 3. Technology and implementation principles

- The application is built with Flutter and Dart. Follow the Flutter/Dart stable toolchain supported by the project.
- Prefer sound null safety, clear types, small cohesive classes, and readable code.
- Use the architecture already established in the repository. If no architecture exists, introduce a lightweight separation of presentation, domain, and data responsibilities. Avoid unnecessary abstraction and over-engineering.
- Keep widgets focused on rendering and user interaction. Put business rules and external-service communication outside UI widgets.
- Keep API/provider integrations behind interfaces or repositories so providers can be replaced without rewriting the UI.
- Use a consistent state-management and dependency-injection approach. Do not introduce a second competing approach without a clear reason.
- Use asynchronous APIs correctly. Handle loading, success, empty, and failure states explicitly.
- Avoid duplicated network requests; use appropriate caching and request cancellation where relevant.
- Do not add a backend, authentication, cloud sync, analytics, ads, or paid services unless an issue explicitly requires them.
- Minimize new dependencies. Before adding a package, verify that it is maintained, compatible with the project's Flutter/Dart versions, and licensed appropriately.

## 4. Real data only in production

- Never present hard-coded sample cities, straight-line connections, fabricated attractions, or placeholder weather as real results.
- Sample and fixture data may be used in unit tests, previews, and clearly identified demo states only.
- Any external data provider must be evaluated for Iran coverage, reliability, rate limits, pricing, terms of service, attribution requirements, and API-key requirements.
- Document the selected provider and its limitations. Keep provider-specific code isolated.
- If a provider cannot return a requested value, show a clear unavailable state. Do not invent or silently extrapolate data.
- Distinguish an estimated value from a provider-supplied value in both code and UI.

## 5. Maps and road routing

- A route shown to the user as a driving route must come from a road-routing service and use the route geometry returned by that service.
- A straight polyline between city coordinates is not a valid substitute for road routing and must never be labelled as a road route.
- Display distance and estimated travel duration from the routing response when available.
- Support origin, destination, and selected intermediate waypoints. Recalculate the route when waypoints change.
- Handle no-route responses, timeouts, rate limits, malformed responses, and offline conditions.
- Respect map tile and routing-provider terms, including required attribution, caching restrictions, and usage limits.
- Do not assume a public tile server is suitable for unrestricted production traffic. Record any operational limitations.

## 6. Places, attractions, and stopovers

- Discover places using a real, documented data source and geographic proximity to the computed route.
- Do not rely on a manually ordered static city list as route discovery.
- Keep place categories and provider-specific mappings out of presentation widgets.
- Show only fields supported by the source. Missing descriptions, opening hours, ratings, or other metadata must remain missing rather than fabricated.
- Allow users to add and remove stopovers and ensure the route is recalculated with selected stops.

## 7. Weather

- Request weather using the actual coordinates of the destination and relevant route stops.
- Match forecast data to the planned travel date.
- Clearly show when the requested date is outside the provider's forecast horizon or data is unavailable.
- Display units and the forecast's update/reference time.
- Do not describe climatological averages or historical observations as a live forecast.
- Cache responses responsibly and respect provider limits and terms.

## 8. Trip planning and persistence

- Keep itinerary-generation rules deterministic and testable. AI-based itinerary generation is not required unless a specific issue adds it.
- Consider route distance, estimated driving time, trip duration, stop order, and reasonable daily driving limits.
- Warn about unrealistic schedules rather than silently creating impossible plans.
- Allow users to adjust stop order and the day assigned to a stop.
- Persist trips locally unless an issue explicitly requests cloud storage or accounts.
- Persist enough information to reopen a trip reliably. Handle schema changes and storage errors safely.
- Confirm destructive actions such as deleting a saved trip.

## 9. UI, language, and accessibility

- The primary UI language is Persian (Farsi), with correct RTL direction and alignment.
- Use localization facilities rather than scattering user-facing strings throughout widgets.
- Keep layout responsive across common Android screen sizes and text scaling settings.
- Use consistent typography, spacing, colors, and component behavior.
- Provide meaningful loading, empty, error, offline, and retry states.
- Do not use icons or color alone to communicate important status.
- Ensure touch targets, contrast, and text readability are reasonable.
- Format dates, numbers, distances, and temperatures consistently for the selected locale. Keep date/time values unambiguous internally and avoid timezone bugs.

## 10. Security and configuration

- Never commit API keys, access tokens, passwords, signing keys, or other secrets.
- Do not place secrets in source code, assets, logs, screenshots, test fixtures, or example configuration files.
- Use documented environment configuration or GitHub Actions Secrets where appropriate.
- Commit only safe placeholders in example configuration files.
- Validate and sanitize external data before using it.
- Avoid logging personal trip details or sensitive user data unnecessarily.
- Request only Android permissions that are essential to a feature, and explain their purpose in the UI when appropriate.

## 11. Code quality and tests

For each issue:
- Run `dart format` on changed Dart files.
- Run `flutter analyze`.
- Add or update unit tests for business rules, parsing, repositories, and error handling.
- Add widget or integration tests for important user flows when practical.
- Test success, empty, failure, and boundary cases—not only the happy path.
- Mock external services in automated tests; tests must not depend on live API availability.
- Do not weaken, delete, or skip existing tests just to make CI pass.
- Fix newly introduced warnings and errors. If an unrelated existing failure blocks validation, report it explicitly.

## 12. GitHub Actions and Android release

- Keep CI reproducible and pin or constrain tool versions deliberately.
- CI should run dependency resolution, formatting checks, static analysis, and tests before producing a release APK.
- Build the APK using the project's documented Flutter/Android toolchain.
- Store signing credentials and provider secrets in GitHub Secrets, never in the repository.
- Upload generated APKs as workflow artifacts with clear version/build naming.
- Do not call an APK release-ready until the workflow succeeds and the APK has been installed and smoke-tested on an emulator or Android device.
- Document build steps and known limitations in the README.

## 13. Definition of done

An issue is complete only when all of the following relevant conditions are met:
- Its acceptance criteria are implemented.
- The implementation uses real data/services where required; no production-facing fake behavior remains.
- Loading, empty, error, and offline behavior are handled where applicable.
- Automated tests are added or updated and pass.
- Formatting and static analysis pass, or pre-existing blockers are clearly documented.
- Documentation is updated for configuration, providers, limitations, and user-visible behavior.
- The pull request summary lists what changed, key design decisions, tests/commands actually run, and anything not completed.

## 14. Final response format for Copilot tasks

At the end of each task, report:
1. **Implemented:** concise list of delivered behavior.
2. **Files changed:** important paths.
3. **Validation:** exact commands run and their actual results.
4. **Limitations:** provider constraints, missing credentials, untested behavior, or follow-up work.
5. **Acceptance criteria:** explicitly state which criteria are met and which are not.

Do not claim completion when any required acceptance criterion remains unmet.
