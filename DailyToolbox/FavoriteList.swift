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
//  FavoriteList.swift
//  DailyToolbox
//

/// The user's favorite tools, read from and written to the stored string.
///
/// Favorites are stored under the "favorites" key as comma-separated tool IDs.
/// The home screen and the menu bar both read them through this type.
struct FavoriteList {

    /// Key the favorites are stored under in user defaults.
    static let storageKey = "favorites"

    /// Retired tool IDs mapped to the ID that replaced them, so existing favorites keep working.
    private static let legacyIDs = ["showGermanHolidays": "showHolidays"]

    /// IDs of the favorite tools.
    let ids: Set<String>

    /// - Parameter stored: the comma-separated IDs as stored in user defaults.
    init(stored: String) {
        ids = Set(stored.split(separator: ",").map(String.init).filter { !$0.isEmpty }
            .map { Self.legacyIDs[$0] ?? $0 })
    }

    func contains(_ item: ToolItem) -> Bool {
        ids.contains(item.id)
    }

    /// Favorite tools in catalogue order.
    func items(in catalogue: [ToolSection] = ToolSection.catalogue) -> [ToolItem] {
        catalogue.flatMap(\.items).filter { ids.contains($0.id) }
    }

    /// The string to store after adding or removing `item`.
    func toggling(_ item: ToolItem) -> String {
        var newIDs = ids
        if newIDs.contains(item.id) { newIDs.remove(item.id) } else { newIDs.insert(item.id) }
        return newIDs.sorted().joined(separator: ",")
    }
}
