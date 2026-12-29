# Hamsafar — Travel Planner Architecture

## Product definition

Hamsafar is an Android-native travel-planning app. It helps users collect places of interest and organize them into trips and visit plans. It is **not** an in-app navigation or route-calculation product.

The map is a geographic view of saved places and the user's location. Selecting a place and asking for directions hands the destination coordinates to an external Android map/navigation app.

## Product boundaries

### In scope
- Save a place by selecting a point on the map and confirming its details.
- Search for a place by name through a replaceable place-search/geocoding provider, select a result, and save it.
- Store place coordinates and user-authored details locally.
- Show saved-place markers on the map, with category/selection styling and a place-details panel.
- Create trips and associate saved places with a trip and (when applicable) a planned day/order.
- Reuse one saved place in multiple trips without duplicating its canonical place record.
- Launch an installed external map/navigation app with the selected place's coordinates.
- Optionally show weather for a selected trip/place through a separate weather provider.
- Support offline viewing of downloaded map data and locally saved places, subject to map-file availability.

### Explicitly out of scope
- In-app turn-by-turn navigation.
- In-app route calculation, road-network routing, route geometry/polyline, ETA or driving-distance calculation.
- Route optimization or automatic ordering of places by driving time/distance.
- A custom backend, server-side database, mandatory account or cloud synchronization.
- Treating a straight line between places as a route.

## Core user flows

### Add a place manually
1. Open the map.
2. Long-press or use an explicit "Add place" action to choose a coordinate.
3. Enter/confirm the name, category, description and optional personal notes.
4. Save the place locally.
5. Display its marker on the map.

### Find and save a place
1. Enter a place name in search.
2. Query the configured search provider.
3. Display returned candidates with their available names, types and coordinates.
4. User selects a result and reviews its location.
5. Save it as a local place.

Search/geocoding is a separate capability from map rendering. Mapsforge renders map data; it must not be assumed to provide a global online place-search service. Provider selection, coverage in Iran, commercial terms, rate limits, attribution and offline behavior must be evaluated in a separate implementation task. Do not hard-code a provider before that review.

### Open external navigation
- From the place details panel, offer an action such as "Navigate".
- Build an Android `ACTION_VIEW` intent using a standard `geo:latitude,longitude?q=latitude,longitude(label)` URI (properly URI-encode the label).
- Let Android resolve a compatible installed map/navigation app; if product UX requires a chooser, use the platform chooser.
- Do not require a Google Maps SDK, Directions API, API key or Hamsafar routing service.
- If no compatible app is installed, show a clear message and keep the place details available.
- Hamsafar does not calculate, preview or promise the route; the selected external app owns navigation behavior.

## Domain model

Keep domain models pure Kotlin and independent of Android, Compose, Room and provider DTOs.

### SavedPlace
- `id`: stable local identifier.
- `name`: required display name.
- `latitude`, `longitude`: validated WGS84 coordinates.
- `category`: user-editable category (for example attraction, nature, restaurant/cafe, accommodation, shopping, service, custom).
- `description`: optional descriptive text.
- `personalNotes`: optional user-authored notes.
- `sourceProvider`, `sourcePlaceId`: optional provenance for imported/search results; not required for manually pinned places.
- `attribution`: optional source attribution/license text where required.
- `createdAt`, `updatedAt`.

Do not make provider-specific fields mandatory for manually created places. Do not assume remote image URLs are permanent; image storage policy should be decided separately.

### Trip
- `id`, `title`, optional destination/summary, start/end dates and timestamps.
- Trip-level preferences/settings only when required by an approved feature.

### TripPlace (association)
- `tripId`, `placeId`.
- Optional planned day/date, visit order, visit status and trip-specific note.
- Unique association constraint for the same trip/place unless a future requirement explicitly supports multiple visits.

The canonical place is stored once. Trip-specific planning state belongs on the association, not on SavedPlace, so the same place can be reused across trips with different visit status/order.

## Architecture

Keep the established Presentation / Domain / Data / Core boundaries.

- **Presentation:** Compose screens, ViewModels and UI state. Map screen renders markers and selection; it does not contain provider or persistence logic.
- **Domain:** SavedPlace, Trip, TripPlace models; repository contracts; use cases for saving/searching/associating places and requesting external navigation intent data only as a platform-neutral destination value.
- **Data:** Room entities/DAOs and repository implementations; provider DTOs and adapters for search/geocoding and weather.
- **Core:** network configuration, result/error types, location abstraction and shared utilities.

Suggested feature areas:
- `features/places`: saved-place list, details, create/edit, search and repository contracts.
- `features/map`: map renderer integration, marker presentation and map-file lifecycle. No routing engine.
- `features/trips`: trip CRUD and TripPlace associations / itinerary planning.
- `features/weather`: independent weather provider and cache, optional to trip planning.
- `core/location`: permission-aware current-location provider.

Use Room for relational trip/place/association data. Use DataStore only for small preferences (e.g. map style, units, last selected map area); do not use it as the primary store for relational place/trip data.

## Map and offline data

Mapsforge is the current candidate renderer for offline vector map files. Before implementation, verify the Android artifact/version, maintenance status, license obligations, file format compatibility, rendering performance and available map-file source. Do not claim that a particular Iran map file, size, freshness or mirror is verified until the repository links and checksum are checked.

Map rendering and place search are separate concerns:
- Offline map rendering uses a locally available map file.
- Saved place markers come from local Room data and can be shown offline.
- Search requires an online provider unless a separately approved offline search dataset is added.
- Do not use the public OpenStreetMap raster tile servers for bulk tile downloading or offline prefetching.

## Weather

Weather is an optional, independent feature and must not be coupled to map rendering or navigation. MET Norway may be evaluated as a provider; before implementation confirm current API terms, User-Agent/contact requirements, parameter availability, update cadence and commercial use conditions. Cache according to provider headers/policy and show the observation/forecast update time. Do not display sample values as live data.

## Privacy, permissions and licensing

- No custom backend or cloud database by default; trip and saved-place data remain on-device.
- Request location permission only when the user invokes a location-dependent feature. Manual pinning and saved-place viewing must work without location permission.
- Validate latitude/longitude ranges and provider responses.
- Keep provider attribution and license obligations visible where required.
- Never embed confidential API keys or shared secrets in the APK.
- Document provider terms, quotas, coverage, attribution and data provenance before enabling a provider in production.

## Non-goals and acceptance guardrails

A feature is not complete merely because a marker is visible. Verify local persistence, empty/error/offline states, coordinate correctness, accessibility/RTL and external-app handoff. Do not add internal routing, route lines, driving ETA or route optimization as an implementation detail; these are explicitly excluded from the product.
