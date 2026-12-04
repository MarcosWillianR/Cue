# Cue

Spaced-repetition flashcards for iPhone. Native SwiftUI, scheduled by FSRS, free, no ads, no accounts.

> **Status:** in development. Stage 1 of 6 (project setup). See [docs/ROADMAP.md](docs/ROADMAP.md).

## What it does (MVP)

- Decks with front/back text cards and an optional *situation* note, shown under the answer like a note in the margin.
- Review sessions with Again / Hard / Good / Easy, scheduled by [FSRS](https://github.com/open-spaced-repetition), the algorithm modern Anki uses.
- A daily limit for new cards (10 by default).
- Stats: reviews per day, day streak and cards due tomorrow.
- CSV import and export.
- A daily reminder through a local notification.

Cards and reviews stay on the device. Nothing is collected.

## Tech

| | |
|---|---|
| Platform | iPhone, iOS 26+ |
| Language | Swift 6 language mode (complete data-race checking) |
| UI | SwiftUI, Observation (`@Observable`), Liquid Glass |
| Storage | SwiftData |
| Tests | Swift Testing |
| Dependencies | None |
| Toolchain | Xcode 27.2, Swift 6.4 |

FSRS is implemented from scratch in the `CueCore` package and tested against the reference implementation.

## Project layout

```
Cue/                  App target (SwiftUI). Default actor isolation: MainActor.
  App/                Entry point and root view
  Features/           One folder per feature (added as features are built)
  Persistence/        SwiftData models (stage 2)
  DesignSystem/       Ruled index card, rating bar, colors, type (stage 4)
Packages/
  CueCore/            Domain: FSRS, daily queue, CSV. No UI, no storage.
docs/                 Architecture and roadmap
```

Why it is split this way: [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md).

## Build and test

1. Open `Cue.xcodeproj` in Xcode 27.2 or later.
2. Run the **Cue** scheme on an iOS 26+ simulator.

Domain tests run on the Mac, without a simulator:

```bash
swift test --package-path Packages/CueCore
```

## Design

A ruled index card look: card content in New York, the interface in SF Pro, Liquid Glass only on controls. Light and dark palettes are checked for WCAG AA contrast, and every screen is designed for Dynamic Type, VoiceOver and Reduce Motion.
