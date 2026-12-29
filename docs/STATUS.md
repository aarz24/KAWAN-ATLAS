# Implementation status · local demonstration (D)

## Scope and paths

- `PRD.md`: provided product specification and release gates.
- `apps/mobile`: Flutter Android demo flavor (`lib/main_demo.dart`), two localization ARB files, accessibility-first list and original synthetic map artwork. No auth, database, telemetry, HTTP, camera, location, notification or third-party SDK is initialized.
- `packages/domain`: pure Dart eligibility, injected fixture clock, event filters, private plan state and closed-poll threshold.
- `docs/STATUS.md`: implementation and evidence ledger.

Toolchain used: Flutter 3.50.4 / Dart 3.14.4, Java 17; Android SDK 36 with build-tools 36.0.0. This is a demo configuration, not a production signing or distribution configuration. Local shell contains no real people or hosts. The map is original synthetic artwork, not OSM tiles. The `demo` debug manifest has the Flutter development-service INTERNET permission; no application code has a network client.

## Implemented and simulated

- B01: local date-to-age-band derivation with raw birth date discarded on route change, protected family and adult widget trees, Indonesian and English strings, light and dark themes. No application network interfaces exist.
- B02: offline WHO-based sample movement card, question/skip/answer, source label and solo completion. Sample health text is **not editorially approved**. The family shell offers a safe session-only movement prompt and generic help, with no adult records or route.
- B03: fictional city selector, identical filter and order from a shared repository for map/list, six sample occurrences, private in-memory idempotent saves, simulated cancellation removing the plan's reminder flag, nine-ballot seeded poll with threshold checked only after closing, synthetic follow-up after host/reviewer simulation, and honest offline report pending state. Demo controls reset the fixture clock or advance it; adult state is wiped when switching to family mode.

## Not implemented / not release-ready

B04–B10 remain. In particular, encrypted durable journals, actual adult assurance and sign-in, vetted hosts, real polling/report delivery, server policies, operator console, medication/food/exercise tools, camera validation, selective sync, data export and account deletion, accessibility device audits, qualified health content review, partner vetting, safeguarding/legal review and Play release evidence do **not** exist. Adult sample saves are in memory only; process death loses them, and no reminders are scheduled. There is no production eligibility bypass because there is no production connected service. Country-specific support contacts are not shown without review. No approval for minors or public distribution is implied.

## Verification

| Check | Result |
|---|---|
| `cd packages/domain && dart pub get && dart format --output=none --set-exit-if-changed lib test && dart analyze && dart test` | Passed; 4 domain tests |
| `cd apps/mobile && flutter pub get && flutter gen-l10n && dart format --output=none --set-exit-if-changed lib test && flutter analyze && flutter test` | Passed; 3 widget tests |
| `cd apps/mobile && flutter build apk --debug --flavor demo --target lib/main_demo.dart` | Passed; API 29 minimum, demo package ID verified with `aapt` |
| `flutter build apk --release --flavor demo --target lib/main_demo.dart --target-platform android-arm64` | Passed; 17.8 MB evaluation APK, debug-signed, no INTERNET permission in merged release manifest |
| Device, airplane mode, 200% text, TalkBack, contrast and landscape | Not run; required before claiming AT01–AT03 / AT23 on device |
| Native network capture and delayed callback isolation | Not run; no network-capable adapter exists in this demo |

Rollback: this is the first commit in an empty repository; restore the prior branch to remove the demo. No migration or external state exists. Next increment is B04, **only after** verifying Android encrypted storage and device lock behavior; do not persist sensitive records in plaintext.
