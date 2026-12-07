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
//  ToolSidebar.swift
//  DailyToolbox
//

import SwiftUI

/// The Mac sidebar: a plain list of tools, grouped like the catalogue,
/// with the favorites on top, as in other Mac apps.
///
/// iPhone and iPad show `HomeView` with its cards instead.
struct ToolSidebar: View {

    let navigation: ToolNavigation
    @Environment(WindowActions.self) private var actions
    @AppStorage(FavoriteList.storageKey) private var favoritesData = ""
    @State private var searchText = ""
    @FocusState private var isSearchFocused: Bool

    /// Selecting a row opens its tool; the open tool is shown selected.
    private var selection: Binding<ToolItem?> {
        Binding(
            get: { navigation.selectedItem },
            set: { item in
                if let item { navigation.select(item) }
            }
        )
    }

    var body: some View {
        let favorites = FavoriteList(stored: favoritesData)
        let results = ToolSearch.results(for: searchText)

        List(selection: selection) {
            if searchText.isEmpty {
                let favoriteItems = favorites.items()
                if !favoriteItems.isEmpty {
                    Section("Favorites") {
                        ForEach(favoriteItems) { item in
                            ToolSidebarRow(item: item, isFavorite: true) { toggleFavorite(item) }
                        }
                    }
                }
                ForEach(ToolSection.catalogue) { section in
                    Section(LocalizedStringKey(section.title)) {
                        ForEach(section.items) { item in
                            ToolSidebarRow(item: item, isFavorite: favorites.contains(item)) { toggleFavorite(item) }
                        }
                    }
                }
            } else {
                ForEach(results) { item in
                    ToolSidebarRow(item: item, isFavorite: favorites.contains(item)) { toggleFavorite(item) }
                }
            }
        }
        .listStyle(.sidebar)
        .overlay {
            if !searchText.isEmpty && results.isEmpty {
                ContentUnavailableView.search(text: searchText)
            }
        }
        .searchable(text: $searchText, placement: .sidebar, prompt: Text("Search tools…"))
        .searchFocused($isSearchFocused)
        // ⌘F in the menu bar.
        .onChange(of: actions.searchRequests) {
            isSearchFocused = true
        }
    }

    private func toggleFavorite(_ item: ToolItem) {
        favoritesData = FavoriteList(stored: favoritesData).toggling(item)
    }
}

#Preview {
    NavigationSplitView {
        ToolSidebar(navigation: ToolNavigation())
    } detail: {
        ToolPlaceholder()
    }
    .environment(WindowActions())
}
