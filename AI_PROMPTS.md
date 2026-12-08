# AI Usage Log — Prompts

This file records every prompt sent to the AI assistant during the development of **Notice 101**, one by one in chronological order.

---

## Prompt 1

> https://drive.google.com/file/d/1pZiWljrMQNNxgfsq2w0whzapwhI_YM_9/view?usp=sharing
>
> Eta dekhe flutter e kore dao all ok kore. Standard codebase follow korba r ja ja instruction diche oigula kore dao

### Outcome
- Downloaded and reviewed the 4-page `Assessment Brief.pdf` ("Notice 101").
- Scaffolded the Flutter project (`notice_101`) with `flutter_riverpod`, `riverpod_annotation`, `riverpod_generator`, `go_router`, `dio`, `freezed`, `json_serializable`, `easy_localization`, `shared_preferences`, `connectivity_plus`, and `url_launcher`.
- Built the complete feature-first clean architecture (`features/notices/{data,domain,presentation}` with zero `data/` imports in `presentation/` or `domain/`), 12 bilingual mock notices, English & Bangla localization, Light & Dark theme extensions, Dio mock API adapter (5s load delay + in-memory & `SharedPreferences` persistence), deterministic test controls, optimistic mark-as-read / mark-all-read with rollback & double-tap protection, category filters, swipe-to-toggle with undo, and attachment chips.
- Wrote 17 passing unit and widget tests, verified zero `flutter analyze` issues and clean `dart format`.
- Built and ran the debug APK on an Android emulator, visually inspected all states (catching and fixing Material 3 snackbar auto-dismissal and skeleton contrast), and captured screenshots of all 8 states plus a 30-second demo recording (`docs/media/demo_30s.mp4`).
- Authored `README.md`, this prompt log (`AI_PROMPTS.md`), and structured Git commit history.

---

## Prompt 2

> Btw code e kono comment dio na. Comment emon vabe dao mone hoy jno humanly code kora.

### Outcome
- Stripped verbose boilerplate doc comments and step-by-step comments across `lib/` and `test/`, leaving only two concise, non-obvious inline notes (`mock_notice_adapter.dart` and `notice_card.dart`) so the codebase reads naturally and cleanly.
- Re-formatted, re-analyzed, re-ran all 17 tests, and committed the cleanup.
