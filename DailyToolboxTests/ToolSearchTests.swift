//
//  ToolSearchTests.swift
//  DailyToolboxTests
//

import Foundation
import Testing
@testable import DailyToolbox

struct ToolSearchTests {

    private let tools = ToolSection.catalogue.flatMap(\.items)

    @Test func emptyQueryFindsNothing() {
        #expect(ToolSearch.results(for: "").isEmpty)
        #expect(ToolSearch.results(for: "   ").isEmpty)
    }

    /// Case doesn't matter, as in the system search.
    @Test func findsToolByNameIgnoringCase() throws {
        let tool = try #require(tools.first)
        let name = NSLocalizedString(tool.name, comment: "")
        #expect(ToolSearch.results(for: name.uppercased()).contains(tool))
        #expect(ToolSearch.results(for: name.lowercased()).contains(tool))
    }

    @Test func findsToolBySubtitle() throws {
        let tool = try #require(tools.first)
        let subtitle = NSLocalizedString(tool.subtitle, comment: "")
        #expect(ToolSearch.results(for: subtitle).contains(tool))
    }

    @Test func unknownTextFindsNothing() {
        #expect(ToolSearch.results(for: "zzzz-no-such-tool").isEmpty)
    }
}
