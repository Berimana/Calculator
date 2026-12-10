//
//  CalculatorEngineTests.swift
//  CalculatorTests
//
//  Unit tests check the logic automatically. Run them with Cmd+U in Xcode.
//  Because CalculatorEngine has no UI, testing it is easy: press "buttons"
//  in code and check the display.
//

import XCTest
@testable import Calculator   // gives the tests access to the app's code

final class CalculatorEngineTests: XCTestCase {

    // A tiny helper to "type" a sequence like "12+3=".
    private func run(_ keys: String) -> String {
        var engine = CalculatorEngine()
        for key in keys {
            switch key {
            case "0"..."9": engine.inputDigit(Int(String(key))!)
            case ".": engine.inputDecimalPoint()
            case "+": engine.setOperation(.add)
            case "-": engine.setOperation(.subtract)
            case "*": engine.setOperation(.multiply)
            case "/": engine.setOperation(.divide)
            case "=": engine.equals()
            case "n": engine.toggleSign()
            case "%": engine.percent()
            case "c": engine.clear()
            default: XCTFail("Unknown key \(key)")
            }
        }
        return engine.display
    }

    func testAddition()            { XCTAssertEqual(run("12+30="), "42") }
    func testDecimalsAreExact()    { XCTAssertEqual(run(".1+.2="), "0.3") }
    func testChainedOperations()   { XCTAssertEqual(run("2+3*4="), "20") } // left to right, like iOS basic mode
    func testRepeatedEquals()      { XCTAssertEqual(run("2+3==="), "11") }
    func testDivisionByZero()      { XCTAssertEqual(run("5/0="), "Error") }
    func testInputAfterError()     { XCTAssertEqual(run("5/0=7"), "7") }
    func testChangeOperation()     { XCTAssertEqual(run("8+-3="), "5") }   // "+" replaced by "-"
    func testToggleSign()          { XCTAssertEqual(run("5n+2="), "-3") }
    func testPercent()             { XCTAssertEqual(run("50%"), "0.5") }
    func testOnlyOneDecimalPoint() { XCTAssertEqual(run("1..5"), "1.5") }
    func testClearEntry()          { XCTAssertEqual(run("5+9c2="), "7") }
    func testOperandReused()       { XCTAssertEqual(run("5+="), "10") }
    func testDigitLimit()          { XCTAssertEqual(run("1234567890"), "123456789") }
    func testBigNumbersUseScientific() {
        XCTAssertTrue(run("99999999*99999999=").contains("E"))
    }
}
