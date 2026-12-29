# Kawan Atlas · offline Android demo

A synthetic, offline-first Flutter demonstration of the first three milestones in [PRD.md](PRD.md). This is **not a launchable health service**: no real organizers, verified adult accounts, hosted events, health journals, delivered reports, or clinical advice exist. The demo needs no keys or backend.

## Run

Install Flutter stable and Android SDK (API 36, build-tools 36); then:

```sh
cd packages/domain && dart pub get && dart analyze && dart test
cd ../../apps/mobile && flutter pub get && flutter gen-l10n
flutter analyze && flutter test
flutter build apk --debug --flavor demo --target lib/main_demo.dart
flutter run --flavor demo --target lib/main_demo.dart
```

The demo Android package ID is `app.kawanatlas.kawan_atlas.demo`. Select Indonesian or English, enter a birth date locally, read the sample lesson, try a solo action, then explore the fictional map and event list. The adult profile is explicitly synthetic: entering an adult birth date **does not establish eligibility for real connected features**. In Me, advance the fixture clock, cancel the saved activity, reset the demo, or switch to the isolated family shell. A poll starts with nine synthetic ballots and allows a tenth before it closes. Reports stay pending locally, never claim delivery. All state disappears when the app process is ended; no data is sent or stored on disk.

See [docs/STATUS.md](docs/STATUS.md) for verification, limitations, and the next increment. No live deployment should be attempted from this branch.
