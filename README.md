# 1 · Calculator

An iPhone-style calculator: + − × ÷, decimals, ±, %, C/AC, chained operations
(2 + 3 × 4 =), repeated equals (2 + 3 = = =), "Error" on division by zero,
and **swipe on the number to delete the last digit**.

## Files, in the order to read and rebuild them

| Order | File | What you learn |
|---|---|---|
| 0 | `Calculator.xcodeproj` | The Xcode project: **double-click it to open and run the app**. It stores the targets and settings (iOS 17, portrait, bundle ID). Xcode edits it for you (blue project icon → **General** / **Build Settings**); don't edit it by hand. |
| 1 | `CalculatorEngine.swift` | The logic, with no UI at all. `enum`, `struct`, `mutating`, `private(set)`, optionals (`Decimal?`), `guard`, `switch`, why `Decimal` instead of `Double`, `NumberFormatter` |
| 2 | `Tests/CalculatorEngineTests.swift` (add a test target first: see the main README) | Unit tests with XCTest. Run them with **⌘U**. Write tests *while* you rebuild the engine. |
| 3 | `CalculatorButton.swift` | Enums with associated values (`.digit(7)`), computed properties, describing the UI as data (`rows`) |
| 4 | `CalculatorViewModel.swift` | MVVM, `@Observable`, the "one function receives every tap" pattern |
| 5 | `ContentView.swift` | SwiftUI layout: `VStack`, `HStack`, `ForEach`, `GeometryReader`, gestures, custom `ButtonStyle`, small reusable views |
| 6 | `CalculatorApp.swift` | The `@main` entry point |

## Concepts to really understand
- **Separating logic and UI.** The engine doesn't import SwiftUI. That's why it can be
  tested in milliseconds, and why you could reuse it in a Mac or Apple Watch app.
- **State machine.** The engine is always in a state (typing a number? an operation
  waiting? an error?). Each button moves it to another state. Draw it on paper!
- **Value types.** `CalculatorEngine` is a struct: when the view model changes it,
  SwiftUI sees a new value and redraws.

