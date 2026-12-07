//
//  AppearanceModeTests.swift
//  DailyToolboxTests
//

import Testing
import UIKit
@testable import DailyToolbox

struct AppearanceModeTests {

    /// System must clear the override, or windows stay in the last forced style.
    @Test func systemFollowsTheDevice() {
        #expect(AppearanceMode.system.interfaceStyle == .unspecified)
    }

    @Test func lightAndDarkForceTheirStyle() {
        #expect(AppearanceMode.light.interfaceStyle == .light)
        #expect(AppearanceMode.dark.interfaceStyle == .dark)
    }

    /// The raw values are stored in user defaults and must not change.
    @Test func storedRawValuesAreStable() {
        #expect(AppearanceMode(rawValue: "system") == .system)
        #expect(AppearanceMode(rawValue: "light") == .light)
        #expect(AppearanceMode(rawValue: "dark") == .dark)
    }
}
