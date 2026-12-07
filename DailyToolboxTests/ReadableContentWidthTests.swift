//
//  ReadableContentWidthTests.swift
//  DailyToolboxTests
//

import Testing
@testable import DailyToolbox

struct ReadableContentWidthTests {

    @Test func narrowColumnsKeepFullWidth() {
        #expect(ReadableContentWidth.padding(forAvailableWidth: 402) == 0)
        #expect(ReadableContentWidth.padding(forAvailableWidth: 720) == 0)
    }

    @Test func wideColumnsAreCentered() {
        #expect(ReadableContentWidth.padding(forAvailableWidth: 1020) == 150)
    }
}
