//
//  FavoriteListTests.swift
//  DailyToolboxTests
//

import Testing
@testable import DailyToolbox

struct FavoriteListTests {

    private let tools = ToolSection.catalogue.flatMap(\.items)

    @Test func emptyStringHasNoFavorites() {
        #expect(FavoriteList(stored: "").ids.isEmpty)
        #expect(FavoriteList(stored: ",,").ids.isEmpty)
    }

    /// Favorites saved under a retired ID must still show up.
    @Test func legacyIDsMapToTheirReplacement() {
        #expect(FavoriteList(stored: "showGermanHolidays").ids == ["showHolidays"])
    }

    @Test func itemsFollowCatalogueOrder() throws {
        let first = try #require(tools.first)
        let last = try #require(tools.last)
        let list = FavoriteList(stored: "\(last.id),\(first.id)")
        #expect(list.items() == [first, last])
    }

    @Test func togglingAddsAndRemoves() throws {
        let tool = try #require(tools.first)
        let added = FavoriteList(stored: "").toggling(tool)
        #expect(FavoriteList(stored: added).contains(tool))
        let removed = FavoriteList(stored: added).toggling(tool)
        #expect(!FavoriteList(stored: removed).contains(tool))
    }
}
