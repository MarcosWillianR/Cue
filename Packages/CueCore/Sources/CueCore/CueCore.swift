// CueCore: the rules of Cue that don't depend on UI or storage.
//
// Planned contents:
//   Scheduling/  FSRS: retrievability, stability, difficulty, next interval (stage 3)
//   Queue/       today's study queue: new-card limit, day boundary at 4 AM (stage 3)
//   CSV/         parsing and writing decks as CSV (stage 5)
//
// Rules for this module:
//   - Import Foundation at most. Never SwiftUI or SwiftData.
//   - Prefer value types (struct, enum) that are Sendable.
//   - Time comes in as a parameter (`now: Date`), never from `Date()` inside
//     the logic, so tests can control it.
//
// Avoid naming any type `CueCore`: a type with the same name as its module
// makes `CueCore.Something` ambiguous for the compiler.
