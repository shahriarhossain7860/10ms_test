# Notice 101

A calm, scannable single-screen student notice board built with **Flutter 3.41 (Dart 3.11)**, **Riverpod codegen**, **Freezed**, **Dio**, **GoRouter**, and **`easy_localization`** (English & Bangla).

Students can scan notices at a glance, distinguish unread items without relying on colour alone, expand notices in place with optimistic mark-as-read, recover kindly from save or load failures with rollback and retry, filter by read status or category, swipe to toggle read/unread with undo, and keep read state persisted across app restarts.

---

## Features Implemented

### Core Requirements
- **Mock API via Dio `HttpClientAdapter`** ([`mock_notice_adapter.dart`](lib/features/notices/data/datasources/mock_notice_adapter.dart)):
  - Loads 12 fictional bilingual (EN + BN) notices from [`assets/mock/notices.json`](assets/mock/notices.json) (including all 5 starter notices verbatim) with a **5-second load delay** so skeleton placeholders are clearly visible.
  - Implements `GET /notices`, `GET /notices?filter=unread`, `POST /notices/{id}/read`, `POST /notices/{id}/unread`, and `POST /notices/read-all`.
  - Keeps read flags in memory inside the mock API and persists them to `SharedPreferences` ([`notice_local_storage.dart`](lib/features/notices/data/datasources/notice_local_storage.dart)) so read state survives full app restarts.
- **All States Handled & Verified**:
  - **Loading**: 5 pulsing skeleton placeholder rows during the 5-second fetch.
  - **Empty**: Friendly `"No notices yet"` empty view when API returns an empty list (via the Test Controls switch or commenting out the response line in `mock_notice_adapter.dart`), plus `"You're all caught up"` when the Unread filter has no remaining unread items.
  - **Error**: Friendly `"Couldn't load notices"` screen with a `Retry` action triggered either by turning off the device internet connection (`connectivity_plus`) or via the deterministic `Fail next load once` switch.
- **Optimistic Updates, Rollback & Double-Tap Protection** ([`notices_controller.dart`](lib/features/notices/presentation/controllers/notices_controller.dart)):
  - Tapping an unread notice expands it in place immediately (no separate detail screen), removes the `New` badge, and counts down the unread badge at once.
  - `Mark all read` optimistically clears all unread badges and rolls back only previously unread items if the save fails.
  - Failed saves roll back kindly (restoring unread state and collapsing the notice) and show a dark snackbar with a `RETRY` action — never raw error text.
  - In-flight IDs (`inFlightIds`) and `isMarkingAllRead` prevent duplicate network requests from rapid double taps.
- **Non-Colour Accessibility**:
  - Unread cards are distinguished without colour alone via bold vs medium title weights, an explicit `New` pill badge with dot, a 4px structural left accent bar, elevated card border/shadow contrast, faded read styling, and full screen-reader `Semantics`.
- **Theme & Localization**:
  - Full Light and Dark mode driven by `ThemeExtension` tokens ([`app_colors.dart`](lib/core/theme/app_colors.dart), [`app_spacing.dart`](lib/core/theme/app_spacing.dart)) using the brief palette (`#0891B2`, `#E6F6FA`, `#0F2530`, `#E5484D`).
  - Complete English (`en`) and Bangla (`bn`) localization via `easy_localization` (including Bengali numeral formatting for counts and timestamps) with zero hard-coded user text.

### Bonus Features
- **Category Filter Chips**: `Exams`, `Classes`, and `General` chips alongside `All` and `Unread` (with live unread count pill).
- **Swipe to Mark Read / Unread with Undo**: Horizontal swipe on any notice snaps the card back smoothly, toggles read/unread optimistically, and shows an `UNDO` snackbar.
- **Attachment Chip**: Notices with links display an interactive attachment chip when expanded in place, opening a clean preview sheet with Copy Link and Open Link actions.

---

## Architecture

Clean feature-first layering with strict dependency boundaries:

```text
lib/
├── main.dart
├── app/
│   ├── app.dart                           # MaterialApp.router (EasyLocalization + ThemeMode + GoRouter)
│   ├── bootstrap.dart                     # Composition root wiring data -> domain ProviderScope overrides
│   └── router/app_router.dart             # Single-route GoRouter (/notices)
├── core/
│   ├── network/connectivity_checker.dart  # Connectivity abstraction + connectivity_plus implementation
│   ├── storage/shared_preferences_provider.dart
│   ├── theme/                             # AppColorsExtension, AppSpacingExtension, AppTheme, ThemeModeController
│   └── utils/locale_formatters.dart       # Localized 12h timestamps & Bengali digits
└── features/notices/
    ├── domain/                            # Entities, failures, repository & debug contracts, abstract providers
    ├── data/                              # Freezed DTOs, Dio MockNoticeAdapter, SharedPreferences storage, repository impl
    └── presentation/                      # Riverpod controllers, NoticesScreen, and decomposed UI widgets
```

**Layer boundary guarantee**: Neither `presentation/` nor `domain/` imports `data/`. Concrete data-layer implementations are wired exclusively in [`bootstrap.dart`](lib/app/bootstrap.dart) via Riverpod `ProviderScope` overrides.

---

## How to Run

### Prerequisites
- Flutter stable SDK (`3.41.x`, Dart `3.11.x`)
- Xcode (for iOS Simulator) or Android SDK / Emulator

### Commands

```bash
# 1. Install dependencies
flutter pub get

# 2. (Optional) Re-run code generation if editing Freezed/Riverpod files
dart run build_runner build

# 3. Verify static analysis, formatting, and tests
dart format --output=none --set-exit-if-changed lib test
flutter analyze
flutter test

# 4. Run on a connected phone / emulator / simulator
flutter run
```

### Verifying All States Manually
Tap the **Test Controls** (`tune`) icon in the top-right header to access deterministic one-shot switches (no random errors):
- **Loading State**: Launch the app or tap **Reload notices now** — skeleton placeholders remain visible for the full 5-second mock API delay.
- **Empty State**: Toggle **Simulate empty response once** and tap **Reload notices now** (or comment out `filtered` in `lib/features/notices/data/datasources/mock_notice_adapter.dart` line 127).
- **Error State**: Turn off the device/emulator internet connection (or toggle **Fail next load once** and reload) to view `"Couldn't load notices"`, then reconnect and tap **Retry**.
- **Save Rollback**: Toggle **Fail next save once**, dismiss the sheet, then tap an unread notice or **Mark all read** — the change rolls back kindly and offers **RETRY**.

---

## Screenshots & 30-Second Screen Recording

Captured on Android phone emulator (`sdk gphone16k arm64`, `1080x2424`):

- **30-second Screen Recording**: [`docs/media/demo_30s.mp4`](docs/media/demo_30s.mp4)

| Loading (5s Skeleton) | Notices (Light) | Notice Opened (In Place) | Save Failed (Rollback) |
| :---: | :---: | :---: | :---: |
| ![Loading](docs/media/screenshots/01_loading.png) | ![Notices](docs/media/screenshots/02_notices_light.png) | ![Opened](docs/media/screenshots/03_notice_opened_inplace.png) | ![Rollback](docs/media/screenshots/04_save_failed_rollback.png) |

| Empty (General) | Empty (Unread Caught Up) | Error State | Bangla + Dark Mode |
| :---: | :---: | :---: | :---: |
| ![Empty](docs/media/screenshots/05_empty_general.png) | ![Unread Empty](docs/media/screenshots/06_empty_unread.png) | ![Error](docs/media/screenshots/07_error_state.png) | ![Bangla Dark](docs/media/screenshots/08_notices_bangla_dark.png) |

---

## Key Decisions

1. **Composition Root via Riverpod Overrides**: Abstract domain providers (`noticeRepositoryProvider`, `noticeDebugControlsProvider`) live in `domain/providers/` and are overridden with concrete data implementations in `bootstrap.dart`. This guarantees `presentation/` never imports `data/` while keeping widget and unit tests effortlessly injectable.
2. **Real Dio `HttpClientAdapter` Mock**: Implementing `HttpClientAdapter` rather than a bypass fake exercises the full Dio request/response/error pipeline, query parameters (`?filter=unread`), status codes, and exception mapping (`DioException` -> sealed `NoticeFailure`).
3. **Keeping Tapped Notices Visible While Expanded on Unread Filter**: When viewing the `Unread` tab and tapping an unread notice, the item stays visible while expanded so the student can read the full text immediately instead of watching it vanish mid-read. Once collapsed or refreshed, it clears cleanly into the `"You're all caught up"` state.
4. **Dual Offline & Deterministic Error Triggers**: Supports both real device connectivity loss (`connectivity_plus`) and deterministic one-shot switches (`Fail next load once`, `Fail next save once`, `Simulate empty response once`) so reviewers can reproduce every failure path reliably without random flakiness.
5. **Material 3 Snackbar Auto-Dismiss**: Set `persist: false` on action snackbars and dismiss active snackbars when starting a fresh reload so stale rollback banners never linger onto Loading, Empty, or Error screens.

---

## What I Cut

- **Search / Full-Text Querying**: Kept the single-screen notice board calm and focused on the brief's filter chips (`All`, `Unread`, `Exams`, `Classes`, `General`) rather than adding search bar chrome.
- **In-App PDF / WebView Renderer**: Attachment chips open a clean preview bottom sheet with Copy Link and external `url_launcher` Open Link instead of bundling a heavy WebView/PDF dependency.
- **Server Pagination / Infinite Scroll**: The mock dataset has 12 notices, so pagination was intentionally omitted to avoid premature complexity.

---

## What I Would Do With More Time

- **Golden Tests**: Add automated visual golden tests across Light/Dark modes, English/Bangla locales, and large dynamic text scales (`textScaler: 1.3x`) to catch visual regressions in CI.
- **Offline Outbox Queue**: Queue mark-as-read mutations locally while offline and automatically flush them when connectivity returns (with conflict resolution).
- **Relative Date Grouping**: Support full ISO-8601 timestamps from a real backend with localized `"Today"` / `"Yesterday"` section headers and push notification deep-linking to auto-expand a specific notice ID via `go_router` query parameters (e.g., `/notices?open=n_006`).

---

## AI Usage Log

All user prompts used during development are logged one by one in [`AI_PROMPTS.md`](AI_PROMPTS.md).

### Summary of AI Assistance
- **Tooling**: Google Antigravity (Gemini) coding assistant.
- **How it was used**:
  1. Parsed the assessment brief PDF (`Assessment Brief.pdf`) and translated every functional, architectural, visual, and deliverable requirement into a clean implementation plan.
  2. Scaffolded the Flutter project, `easy_localization` EN/BN dictionaries, 12-item mock JSON dataset, theme extensions, domain/data/presentation layers, and Riverpod/Freezed codegen.
  3. Wrote 17 automated unit and widget tests covering the Dio mock adapter, persistence across restarts, optimistic updates, rollbacks, double-tap protection, filtering, and localization.
  4. Verified the running APK live on an Android emulator, visually inspected every captured screenshot (catching and fixing Material 3 snackbar persistence and light-mode skeleton contrast), and recorded the 30-second walkthrough video.
