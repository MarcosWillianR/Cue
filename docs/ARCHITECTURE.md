# Architecture

## Goals

1. The domain (FSRS, the daily queue, CSV) is testable on the Mac, without a simulator.
2. Little ceremony: code exists because a screen or a rule needs it.
3. Work with SwiftData the way Apple designed it, not against it.

## Decision: feature folders + light MVVM

The app is split by feature. A view gets an `@Observable` model only when it holds real logic: the study session (a small state machine) and CSV import (parsing, column mapping, errors). Simple screens such as the deck list read SwiftData directly with `@Query`.

The rules that don't need UI or storage live in a separate Swift package, `CueCore`.

### Alternative considered: strict MVVM with repositories

Every screen gets a view model, and SwiftData sits behind protocols such as `DeckRepository`.

Not chosen because:

- `@Query` only works inside a `View`, so every list would need hand-written fetching and change observation.
- At this size it doubles the files without adding tests that matter: the logic worth testing is already in `CueCore`.

Revisit if the app gains sync (CloudKit) or a second storage backend.

## Layers and dependencies

```
Features ──▶ Persistence ──▶ CueCore
   │              ▲             ▲
   └──▶ DesignSystem            │
   └────────────────────────────┘
```

| Layer | Where | Knows about | Never imports |
|---|---|---|---|
| `CueCore` | `Packages/CueCore` | Foundation | SwiftUI, SwiftData |
| Persistence | `Cue/Persistence` | SwiftData, CueCore | SwiftUI |
| DesignSystem | `Cue/DesignSystem` | SwiftUI | SwiftData |
| Features | `Cue/Features/<Name>` | everything above | |
| App | `Cue/App` | entry point, `ModelContainer`, root view | |

`@Model` classes store the scheduling state. Before calling FSRS, Persistence copies that state into plain `CueCore` values, and it writes the result back afterwards. FSRS never sees a SwiftData object.

## Concurrency

- **App target:** Swift 6 language mode, *Default Actor Isolation = MainActor*, *Approachable Concurrency* on. Code runs on the main actor unless it says otherwise, which is the right default for UI.
- **CueCore:** Swift 6 language mode, no default isolation. Types are `Sendable` values, so they can be used from any actor.
- **Heavy work** (parsing a large CSV) goes into a `@concurrent` function, so it leaves the main actor explicitly.
- **Time** is passed in as `now: Date` and never read inside the logic, so tests control it.

## Testing

| What | Where | How |
|---|---|---|
| FSRS, daily queue, CSV | `Packages/CueCore/Tests` | `swift test`, on the Mac |
| SwiftData models and mapping | App test target (session 4) | in-memory `ModelContainer` |
| Study session model | App test target | Swift Testing, no UI |

## Folder layout

```
Cue/
  App/              CueApp (entry), root view
  Persistence/      Deck, Card, ReviewLog (@Model)
  DesignSystem/     IndexCard, RuledBackground, RatingBar, colors, type
  Features/
    Decks/          deck list, new deck
    DeckDetail/     cards of a deck
    CardEditor/     new and edit card
    Study/          StudyView + StudySession (@Observable)
    Stats/          charts (Swift Charts)
    Settings/       limits, reminder, data
    Import/         ImportView + CSVImportModel (@Observable)
Packages/CueCore/
  Sources/CueCore/
    Scheduling/     FSRS
    Queue/          today's queue
    CSV/            parse and write
```

Folders are created when their first file is written. The `Cue/` folder is a synchronized folder in Xcode, so new files on disk join the target on their own.
