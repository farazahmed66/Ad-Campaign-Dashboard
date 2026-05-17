# Ad Campaign Performance Dashboard

A Flutter mobile application for monitoring ad campaign metrics in real-time, detecting anomalies via an ML endpoint, and visualising spend and CTR performance.

---

## Table of Contents

- [Setup](#setup)
- [Architecture](#architecture)
- [Screens](#screens)
- [API](#api)
- [Assumptions](#assumptions)

---

## Setup

### Prerequisites

| Tool | Version |
|---|---|
| Flutter SDK | ≥ 3.9.0 |
| Dart SDK | ≥ 3.9.2 |
| Android Studio / Xcode | Latest stable |
| Android minSdk | 21 |
| Java | 11 |

### Install dependencies

```bash
flutter pub get
```

### Run code generation

Retrofit and Freezed require generated files. Run once after cloning or after changing any annotated class:

```bash
dart run build_runner build --delete-conflicting-outputs
```

### Run the app

```bash
# Debug
flutter run

# Release (Android)
flutter run --release
```

### Android — Push Notifications

`flutter_local_notifications` requires core library desugaring, which is already configured in `android/app/build.gradle.kts`. No additional steps needed.

On first launch the app requests the `POST_NOTIFICATIONS` runtime permission (Android 13+). If denied, anomaly alerts will still appear in-app as snack bars but will not fire OS-level notifications.

### iOS — Push Notifications

The plugin requests alert/badge/sound permission on first launch via `DarwinInitializationSettings`. No manual `Info.plist` changes are required.

---

## Architecture

The project follows **Clean Architecture** with an **MVVM** presentation layer, wired together with **Riverpod** for dependency injection and state management.

```
┌─────────────────────────────────────────────────────────┐
│                    Presentation Layer                   │
│                                                         │
│   Screen  ──watch──▶  ViewModel (StateNotifier)        │
│     │                      │                            │
│     │                   onEvent()                       │
│     └──────────────────────┘                            │
└──────────────────────────┬──────────────────────────────┘
                           │ calls
┌──────────────────────────▼──────────────────────────────┐
│                     Domain Layer                        │
│                                                         │
│              UseCase  ──calls──▶  Repository            │
│                                   (interface)           │
└──────────────────────────┬──────────────────────────────┘
                           │ implements
┌──────────────────────────▼──────────────────────────────┐
│                     Network Layer                       │
│                                                         │
│   RepositoryImpl ──▶ RemoteDataSourceImpl               │
│                            │                            │
│                      Retrofit API                       │
│                      (Dio + Interceptors)               │
└─────────────────────────────────────────────────────────┘
```

### Key patterns

**Result type** — every repository method returns `Result<T>`, a sealed class with four states:

```
Result<T>
  ├── Success<T>   data: T
  ├── Failure<T>   message: String
  ├── Loading<T>
  └── Empty<T>
```

Screens switch exhaustively on `Result` — there are no unchecked nullable returns crossing layer boundaries.

**Events** — ViewModels receive typed event objects (`sealed class`) instead of raw method calls, keeping all state transitions in one place.

**State** — Freezed `@freezed` classes are used for all ViewModel states, giving immutable `copyWith` for free.

**Dependency injection** — Riverpod `Provider` / `StateNotifierProvider` wires the full graph at the `riverpod_setup.dart` entrypoint. No service locators or globals.

**Routing** — `go_router` with a `ShellRoute` wrapping the three main tabs. The splash screen and campaign details are standalone routes outside the shell.

### Folder structure

```
lib/
├── constant/          # Route paths and names
├── core/              # Theme, colours, text styles, extensions,
│                      # Result type, ErrorHandler, DioInterceptor,
│                      # NotificationService, Router
├── custom_widget/     # Shared UI components (AppCard, AppShell,
│                      # BottomNavBar, AppScreenHeader …)
├── di/                # Riverpod provider graph
├── domain/
│   ├── entity/        # Plain Dart models (no framework deps)
│   ├── repository/    # Abstract repository interfaces
│   └── use_case/      # One class per business operation
├── network/
│   ├── api/           # Retrofit service + network constants
│   └── repository/    # Concrete repository + data source impls
└── presentation/
    ├── alert/         # Anomaly Alerts screen
    ├── campaign_details/
    ├── campaign_list/
    ├── profile/
    ├── spend_summary_screen/
    └── splash/
```

---

## Screens

| # | Screen | Description |
|---|---|---|
| 1 | Splash | Animated brand screen, auto-navigates after 2.6 s |
| 2 | Campaign List | Pageable list with search and status filter tabs |
| 3 | Campaign Details | Metrics, CTR chart, 7-day ML forecast |
| 4 | Spend Summary | Multi-channel spend breakdown by date range |
| 5 | Anomaly Alerts | 30 s polling loop; ML anomaly flags as colour-coded cards; OS push notifications |
| 6 | Profile | Placeholder — coming in a future release |

---

## API

All requests go to a **Postman mock server** defined in `NetworkConstant.baseUrl`. To point the app at a real backend, replace that constant with your environment URL.

| Method | Endpoint | Used by |
|---|---|---|
| `GET` | `/campaigns` | Campaign List |
| `GET` | `/campaigns/{id}` | Campaign Details |
| `GET` | `/campaigns/{id}/history` | CTR Chart |
| `GET` | `/campaigns/summary` | Spend Summary |
| `GET` | `/campaigns/metrics/live` | Anomaly Alert polling |
| `POST` | `/forecast/ctr` | CTR Forecast |
| `POST` | `/anomaly/detect` | ML Anomaly Detection |

### Response shape conventions

- Success bodies contain the resource at the top level or nested under a single key.
- Error bodies are expected to carry a `message` string. If absent, the HTTP status code is shown instead.
- Non-JSON string responses are decoded in the Dio interceptor before reaching the repository.

---

## Assumptions

### API & data

1. **Mock server** — the app was built against a Postman mock. Real backend responses must follow the same JSON shape as the mock; no migration layer exists.
2. **Anomaly endpoint is synchronous** — `/anomaly/detect` is assumed to return results immediately. If the real ML service is async (e.g. job queue), the polling logic will need a follow-up fetch.
3. **Live metrics endpoint returns a snapshot** — `GET /campaigns/metrics/live` is assumed to always return the most recent window of data; the app does not maintain a sliding buffer client-side.
4. **Currency** — all monetary values are displayed as-is from the API (`SAR`). No currency conversion or localisation is applied.
5. **Anomaly type strings** — alert card colour is determined by whether `type` contains `"spike"` or `"high"` (red) or not (yellow). The ML endpoint must use consistent type naming for this to work correctly.

### Notifications

6. **Single device** — push notifications are local only (no FCM/APNs remote push). They fire on the device that detects the anomaly.
7. **Permission is requested once** — if the user denies the permission on first launch, the app does not re-request. The user must re-enable from device settings.
8. **Notification toggle persists** — the enabled/disabled state is stored in `SharedPreferences` and survives app restarts.

### Polling

9. **30-second interval is fixed** — the alert screen polls every 30 seconds. The interval is not configurable from the backend or from settings.
10. **Polling stops when the Alerts screen is not visible** — `StateNotifierProvider.autoDispose` is used, so the timer is cancelled when the user navigates away and restarted when they return. Background polling is not implemented.

### Platform

11. **Android core library desugaring is enabled** — required by `flutter_local_notifications` for Java 8 time API support on pre-API-26 devices. The `desugar_jdk_libs:2.1.4` dependency is already in `build.gradle.kts`.
12. **Release signing uses debug keys** — the release build type is configured with `signingConfigs.getByName("debug")`. A production keystore must be configured before submitting to the Play Store.
13. **iOS background fetch is not configured** — the app does not register for background execution on iOS. The 30-second polling only runs while the app is in the foreground.

### Forecast

14. **Forecast horizon is 7 days** — the `POST /forecast/ctr` request always sends `"horizon_days": 7`. This is not user-configurable.
15. **Forecast requires history** — if the campaign has no historical CTR data, the forecast request is skipped entirely and the chart shows an empty state.
