//
//  DecimalInputTests.swift
//  DailyToolboxTests
//

import Foundation
import Testing
@testable import DailyToolbox

struct DecimalInputTests {

    private let german = Locale(identifier: "de_DE")
    private let english = Locale(identifier: "en_US")

    @Test func parsesCommaAndDot() {
        #expect(DecimalInput.parse("0,3") == 0.3)
        #expect(DecimalInput.parse("0.3") == 0.3)
        #expect(DecimalInput.parse(" 120 ") == 120)
        #expect(DecimalInput.parse("") == nil)
        #expect(DecimalInput.parse("abc") == nil)
    }

    @Test func storesWithDot() {
        #expect(DecimalInput.storageString("0,30") == "0.30")
    }

    @Test func showsLocaleSeparatorWhileTyping() {
        #expect(DecimalInput.displayString("0.3", locale: german) == "0,3")
        #expect(DecimalInput.displayString("0,3", locale: english) == "0.3")
    }

    @Test func formatsValuesWithoutGrouping() {
        // A grouped "1.500" would be read back as 1.5 W.
        #expect(DecimalInput.displayString(1500, locale: german) == "1500")
        #expect(DecimalInput.displayString(1500, locale: english) == "1500")
        #expect(DecimalInput.displayString(0.3, locale: german) == "0,3")
        #expect(DecimalInput.parse(DecimalInput.displayString(2200, locale: german)) == 2200)
    }
}
