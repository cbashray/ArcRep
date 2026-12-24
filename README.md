<div align="center">

<img src="assets/images/logo.png" width="120" height="120" alt="ArcRep Logo" />

# ArcRep

### Precision Lifting & AI-Powered Fitness Platform

[![Flutter](https://img.shields.io/badge/Flutter-3.24+-02569B?style=for-the-badge&logo=flutter&logoColor=white)](https://flutter.dev)
[![Dart](https://img.shields.io/badge/Dart-3.4+-0175C2?style=for-the-badge&logo=dart&logoColor=white)](https://dart.dev)
[![Riverpod](https://img.shields.io/badge/Riverpod-2.6-00A859?style=for-the-badge)](https://riverpod.dev)
[![Supabase](https://img.shields.io/badge/Supabase-2.17-3ECF8E?style=for-the-badge&logo=supabase&logoColor=white)](https://supabase.com)
[![License](https://img.shields.io/badge/License-All_Rights_Reserved-red?style=for-the-badge)](LICENSE)

**ArcRep** is an offline-first, data-dense gym and athletic performance app built with Flutter.  
Designed for lifters and athletes who want precision tracking: log workouts with live timers and auto-calculating 1RMs, watch bundled exercise demo videos, analyze volume trends, track macros, hydration, and daily habits, compete on leaderboards, generate adaptive routines, and get post-workout reviews from an AI coach.

[Features](#-features) · [Navigation](#-navigation-tabs) · [Exercise Library](#-exercise-library) · [Getting Started](#-getting-started) · [Architecture](#-architecture) · [Build & Release](#-build--release) · [Roadmap](#-roadmap)

</div>

---

## Navigation Tabs

ArcRep uses a persistent bottom navigation shell powered by `StatefulShellRoute` so state is preserved seamlessly across your training session:

| Tab | Focus Area | Highlights |
|---|---|---|
| **Dashboard** | Command Center | Active streaks, weekly volume, PR alerts, quick-start workouts & shortcuts |
| **Workouts** | Routines & Logger | Push/Pull/Legs/Full-Body routines, custom templates, live set logger, custom duration & rest timer |
| **Nutrition** | Diet & Hydration | Macro tracker (calories, protein, carbs, fat), Water Tracker & meal suggestions |
| **Progress** | Analytics & Records | Interactive `fl_chart` volume trends, body metrics, PR vault & PDF summary reports |
| **AI Coach** | Smart Guidance | Conversational coach for workout adjustments, substitutions & recovery guidance |

---

## Features

<table>
<tr>
<td width="50%">

### Workout Logging & Precision Sets
- **Live Active Workout Logger** with session stopwatch, custom duration logging, and rest timer
- Auto-calculated **Estimated 1RM** using the Epley formula with real-time PR detection
- Pre-built **Workout Templates** (Push, Pull, Legs, Upper, Lower, Full Body)
- Create, customize, and launch custom workout templates in one tap
- Full workout history with per-set weight, reps, and RPE tracking

</td>
<td width="50%">

### AI Workout Review & Substitution
- **Post-Workout Review** — Automated scoring out of 10, volume overload checks, muscle balance, and recovery estimates
- **Exercise Substitution** — Alternatives matched to available equipment (Barbell, Dumbbell, Cable, Machine, Bodyweight)
- **Adaptive Routine Generator** — Routines tailored to target split, experience level, and equipment

</td>
</tr>
<tr>
<td>

### Nutrition, Hydration & Habits
- **Water Intake Tracker** — Quick-add logging (`+250ml`, `+500ml`, custom), progress rings, and daily goals
- **Macro Dashboard** — Daily calorie, protein, carb, and fat tracking
- **Habit Tracker** — Track daily consistency habits alongside your training

</td>
<td>

### Gamification & Leaderboard
- **Community Leaderboard** — Gold, Silver, and Bronze podium rankings by XP, tonnage, and streaks
- **Weekly Quests** — Claimable XP challenges for consistency, hydration, and volume
- **Achievement Badges** — Milestones for workouts completed, total tonnage, and streaks

</td>
</tr>
<tr>
<td>

### Progress Analytics & PDF Reports
- **Interactive Volume Charts** powered by `fl_chart`
- **Summary Reports** — Weekly and monthly performance summaries with PDF export and system share sheet
- **Body Metrics Tracker** — Log weight, body fat %, and measurements over time
- **Personal Record Vault** — Track all-time bests across compound and accessory lifts

</td>
<td>

### Volt Beast Theme & System Settings
- **Volt Beast Design System** — Near-black dark canvas paired with electric volt (`#C6FF00`) and blaze orange (`#FF5A1F`) accents, plus a high-contrast light mode
- **Typography** — Bebas Neue, Oswald, and Inter via `google_fonts`
- **Daily Workout Reminders** — Scheduled local notifications and rest timer alerts
- **Data Portability** — Local JSON/CSV export and privacy-first `shared_preferences` storage

</td>
</tr>
</table>

---

## Exercise Library

ArcRep ships with **401 seeded exercises** and **329 bundled MP4 demonstration videos** across **9 categories**:

| Category | Demo Videos |
|---|---:|
| **Back** | 71 |
| **Legs** | 67 |
| **Shoulders** | 42 |
| **Core** | 41 |
| **Chest** | 32 |
| **Triceps** | 28 |
| **Biceps** | 21 |
| **Cardio** | 19 |
| **Forearms** | 8 |
| **Total** | **329** |

Videos play inline on exercise detail screens via `video_player` with full offline availability.

---

## Getting Started

### Prerequisites

| Tool | Minimum Version |
|---|---|
| Flutter SDK | `>= 3.24.0` |
| Dart SDK | `>= 3.4.0` |

### Installation

```bash
# Clone the repository
git clone https://github.com/cbashray/ArcRep.git
cd ArcRep

# Install dependencies
flutter pub get

# Run on a connected device, emulator, or web
flutter run
```

> **Offline-Ready:** ArcRep works offline out of the box with seeded demo data and persistent local storage via `shared_preferences`.

### Demo Account

Tap **"Try Demo Account"** on the sign-in screen to explore pre-populated workout history, personal records, and active habits under `demo@arcrep.app`.

### Testing & Analysis

```bash
flutter analyze
flutter test
```

Test suites live under `test/`: `app_smoke_test.dart`, `badges_and_ui_test.dart`, `exercise_library_test.dart`, `profile_edit_test.dart`, and `workout_logging_test.dart`.

---

## Build & Release

### Android APK

```bash
# Universal release APK
flutter build apk --release

# Smaller per-ABI APKs (optional)
flutter build apk --release --split-per-abi
```

Output is written to `build/app/outputs/flutter-apk/app-release.apk`.

### Release Signing

`android/app/build.gradle.kts` reads signing credentials from `android/key.properties` when present (and falls back to debug signing otherwise):

```properties
storePassword=YOUR_STORE_PASSWORD
keyPassword=YOUR_KEY_PASSWORD
keyAlias=YOUR_KEY_ALIAS
storeFile=path/to/upload-keystore.jks
```

> Keep `android/key.properties` and your `.jks`/`.keystore` file out of version control. A release-signed APK is required for store distribution (e.g., Google Play, Uptodown).

---

## Architecture

ArcRep follows a **Feature-First Clean Architecture** with Riverpod for state management and GoRouter for declarative navigation:

```text
lib/
├── main.dart                          # Entrypoint & ProviderScope initialization
├── core/
│   ├── config/                        # SupabaseConfig & environment overrides
│   ├── constants/                     # AppConstants & defaults
│   ├── errors/                        # Failure types
│   ├── providers/                     # Global repository & theme providers
│   ├── routers/                       # GoRouter & StatefulShellRoute
│   ├── services/                      # NotificationService (local reminders & timers)
│   ├── theme/                         # Volt Beast light & dark themes
│   └── utils/                         # String and calculation utilities
└── features/
    ├── auth/                          # Auth repository, user entity & sign-in UI
    ├── dashboard/                     # Command center dashboard & quick actions
    ├── workouts/                      # Active logger, templates, history & PR detector
    ├── exercise_library/              # 401-exercise catalog, seed data & video player
    ├── habits/                        # Daily habit tracking
    ├── nutrition/                     # Macro & water tracking
    ├── progress/                      # fl_chart analytics, body metrics & PDF reports
    ├── settings/                      # Theme, reminders & CSV/JSON export
    ├── shared/                        # Reusable UI components & gamification
    └── ai/
        ├── adaptive_workout/          # Adaptive workout plan generator
        └── fitness_coach/             # Conversational AI coach
```

Each feature separates concerns into:
- **`domain/`**: Pure Dart entities and repository interfaces.
- **`data/`**: Concrete repository implementations (local persistence and seed loaders).
- **`presentation/`**: Riverpod providers and UI screens/widgets.

---

## Tech Stack

| Layer | Package / Technology |
|---|---|
| **Framework** | Flutter (`sdk >= 3.4.0 < 4.0.0`) |
| **State Management** | `flutter_riverpod` (`^2.6.1`) |
| **Navigation** | `go_router` (`^14.6.2`) |
| **Backend** | `supabase_flutter` (`^2.17.2`) |
| **Local Storage** | `shared_preferences` (`^2.3.4`) |
| **Charts** | `fl_chart` (`^0.70.0`) |
| **Video Playback** | `video_player` (`^2.9.2`) |
| **Typography** | `google_fonts` (`^6.2.1`) |
| **Reports & Sharing** | `pdf` (`^3.11.1`), `share_plus` (`^10.0.0`), `path_provider` (`^2.1.4`) |
| **Notifications** | `flutter_local_notifications` (`^18.0.1`) |
| **Utilities** | `intl` (`^0.20.2`), `equatable` (`^2.0.7`), `uuid` (`^4.5.1`) |
| **Testing & Linting** | `flutter_test`, `flutter_lints` (`^5.0.0`) |

---

## Roadmap

- [x] **Offline-first operation** with seeded data and local persistence
- [x] **401-exercise library** with **329 bundled MP4 demo videos** across 9 categories
- [x] **Active workout logger** with custom duration, rest timer, 1RM calculation, and PR detection
- [x] **Interactive volume & progress charts** with `fl_chart`
- [x] **Gamification system** with XP, weekly quests, leaderboard, and badges
- [x] **AI coach, adaptive routines & post-workout analysis**
- [x] **PDF summary reports** and local data export
- [x] **Volt Beast UI overhaul** and updated `ArcRep` brand identity
- [ ] **Full multi-device cloud sync** via Supabase
- [ ] **Wearable health sync** (Apple HealthKit & Google Health Connect)
- [ ] **Camera pose estimation** for real-time form feedback

---

## License

Copyright © 2026 cbashray. **All Rights Reserved.**  
See [LICENSE](LICENSE) for full terms. No permission is granted to copy, reproduce, modify, distribute, or use any part of this project without prior written permission.

<div align="center">

Built by [@cbashray](https://github.com/cbashray)

</div>
