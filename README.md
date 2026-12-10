# 1 · Calculator

An iPhone-style calculator: + − × ÷, decimals, ±, %, C/AC, chained operations
(2 + 3 × 4 =), repeated equals (2 + 3 = = =), "Error" on division by zero,
and **swipe on the number to delete the last digit**.

## Files, in the order to read and rebuild them

| Order | File | What you learn |
|---|---|---|
| 1 | `CalculatorEngine.swift` | The logic, with no UI at all. `enum`, `struct`, `mutating`, `private(set)`, optionals (`Decimal?`), `guard`, `switch`, why `Decimal` instead of `Double`, `NumberFormatter` |
| 2 | `TestsToAdd/CalculatorEngineTests.swift` (see the main README to add it) | Unit tests with XCTest. Run them with **⌘U**. Write tests *while* you rebuild the engine. |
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

## Exercises (easy → hard)
1. Change the colors and the font of the keys.
2. Add a haptic vibration on every key (`UIImpactFeedbackGenerator`).
3. Show the operation in progress in small text above the result (`12 +`).
4. Make `%` work like on iOS: in `50 + 10 %`, 10 % means 10 % *of 50*. Add a test first!
5. Add a history list of past calculations (a new array in the view model + a `List` in a sheet).
6. Support operator precedence: `2 + 3 × 4 = 14`. (Hint: keep two pending operations, or
   look up the "shunting-yard" algorithm.)
7. Landscape mode with scientific keys (sin, cos, √, x²).
