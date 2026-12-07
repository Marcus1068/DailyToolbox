/*

Copyright 2020-2026 Marcus Deuß

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

http://www.apache.org/licenses/LICENSE-2.0

Unless required by applicable law or agreed to in writing, software
distributed under the License is distributed on an "AS IS" BASIS,
WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
See the License for the specific language governing permissions and
limitations under the License.

*/

//
//  DailyToolboxCommands.swift
//  DailyToolbox
//

import SwiftUI

/// The app's menu bar commands: the Mac menu bar, and the shortcut list
/// shown when holding ⌘ on an iPad with a keyboard.
///
/// Each command acts on the front window through its focused values.
/// The standard Edit menu stays, so copy, paste and undo work in text fields.
/// `MenuController` removes the menus that can't be replaced from here.
struct DailyToolboxCommands: Commands {

    @FocusedValue(\.toolNavigation) private var navigation
    @FocusedValue(\.selectedTool) private var selectedTool
    @FocusedValue(\.windowActions) private var actions
    @AppStorage(FavoriteList.storageKey) private var favoritesData = ""
    @Environment(\.openURL) private var openURL
    @Environment(\.openWindow) private var openWindow

    /// Number keys ⌘1 to ⌘9 open the first nine favorites.
    private static let favoriteKeys: [KeyEquivalent] = ["1", "2", "3", "4", "5", "6", "7", "8", "9"]

    var body: some Commands {
        CommandGroup(replacing: .appInfo) {
            Button("About DailyToolbox") { actions?.showAbout() }
                .disabled(actions == nil)
        }

        CommandGroup(replacing: .appSettings) {
            #if targetEnvironment(macCatalyst)
            // Also works while the settings window itself is in front.
            Button("Settings…") {
                openWindow(id: DailyToolboxApp.settingsWindowID, value: DailyToolboxApp.settingsWindowID)
            }
            .keyboardShortcut(",", modifiers: .command)
            #else
            Button("Settings…") { actions?.showSettings() }
                .keyboardShortcut(",", modifiers: .command)
                .disabled(actions == nil)
            #endif
        }

        CommandMenu("Tools") {
            toolsMenuContent
        }

        CommandGroup(after: .help) {
            Button("DailyToolbox Support") {
                if let url = Global.supportURL { openURL(url) }
            }
            Button("Privacy Policy") {
                if let url = Global.privacyURL { openURL(url) }
            }
        }
    }

    @ViewBuilder
    private var toolsMenuContent: some View {
        let favorites = FavoriteList(stored: favoritesData)
        let favoriteItems = favorites.items()

        // On the Mac, `MenuController` removes the system Find menu, which
        // also uses ⌘F.
        Button("Search Tools") {
            navigation?.showCatalogue()
            actions?.requestSearch()
        }
        .keyboardShortcut("f", modifiers: .command)
        .disabled(actions == nil)

        if !favoriteItems.isEmpty {
            Section("Favorites") {
                ForEach(favoriteItems.enumerated(), id: \.element.id) { index, item in
                    if index < Self.favoriteKeys.count {
                        toolButton(item)
                            .keyboardShortcut(Self.favoriteKeys[index], modifiers: .command)
                    } else {
                        toolButton(item)
                    }
                }
            }
        }

        Section {
            ForEach(ToolSection.catalogue) { section in
                Menu(LocalizedStringKey(section.title)) {
                    ForEach(section.items) { item in
                        toolButton(item)
                    }
                }
            }
        }

        Section {
            Button(selectedTool.map { favorites.contains($0) } == true
                   ? LocalizedStringKey("Remove from Favorites")
                   : LocalizedStringKey("Add to Favorites")) {
                // Read at the time of the click, not when the menu was built.
                if let tool = navigation?.selectedItem {
                    favoritesData = FavoriteList(stored: favoritesData).toggling(tool)
                }
            }
            .keyboardShortcut("d", modifiers: .command)
            .disabled(selectedTool == nil)
        }
    }

    private func toolButton(_ item: ToolItem) -> some View {
        Button(LocalizedStringKey(item.name)) { navigation?.select(item) }
            .disabled(navigation == nil)
    }
}
