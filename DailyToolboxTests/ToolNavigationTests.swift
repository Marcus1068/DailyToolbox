//
//  ToolNavigationTests.swift
//  DailyToolboxTests
//

import Testing
@testable import DailyToolbox

@MainActor
struct ToolNavigationTests {

    private let tools = ToolSection.catalogue.flatMap(\.items)

    @Test func narrowLayoutStartsOnCatalogue() {
        let navigation = ToolNavigation(initialItem: tools.first)
        #expect(navigation.selectedItem == tools.first)   // wide layout: detail column filled
        #expect(navigation.compactPath.isEmpty)            // narrow layout: catalogue
    }

    @Test func selectingOpensToolInBothLayouts() throws {
        let navigation = ToolNavigation(initialItem: tools.first)
        let tool = try #require(tools.last)
        navigation.select(tool)
        #expect(navigation.selectedItem == tool)
        #expect(navigation.compactPath == [tool])
    }

    /// Folding an iPhone Duo switches to the narrow layout, which rebuilds its
    /// stack from `compactPath`; the tool opened in the wide layout must be on it.
    @Test func toolOpenedWideIsOpenAfterFolding() throws {
        let navigation = ToolNavigation(initialItem: tools.first)
        let tool = try #require(tools.dropFirst().first)
        navigation.select(tool)
        #expect(navigation.compactPath.last == tool)
    }

    @Test func backReturnsToCatalogueButKeepsDetail() throws {
        let navigation = ToolNavigation()
        let tool = try #require(tools.last)
        navigation.select(tool)
        navigation.compactPath = []                        // back button / swipe back
        #expect(navigation.compactPath.isEmpty)
        #expect(navigation.selectedItem == tool)           // unfolding still shows it
    }

    @Test func pushingThroughPathSelectsTool() throws {
        let navigation = ToolNavigation()
        let tool = try #require(tools.first)
        navigation.compactPath = [tool]
        #expect(navigation.selectedItem == tool)
        #expect(navigation.isShowingTool)
    }

    /// ⌘F (Search Tools) goes back to the catalogue in the narrow layout,
    /// and keeps the tool in the wide layout's detail column.
    @Test func showCatalogueKeepsDetail() throws {
        let navigation = ToolNavigation()
        let tool = try #require(tools.first)
        navigation.select(tool)
        navigation.showCatalogue()
        #expect(navigation.compactPath.isEmpty)
        #expect(navigation.selectedItem == tool)
    }
}
