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
//  ToolSidebarRow.swift
//  DailyToolbox
//

import SwiftUI

/// One tool in the Mac sidebar: its colored symbol and name, the subtitle
/// as a tooltip, and a context menu to add or remove it as a favorite.
struct ToolSidebarRow: View {

    let item: ToolItem
    let isFavorite: Bool
    let toggleFavorite: () -> Void

    var body: some View {
        Label {
            Text(LocalizedStringKey(item.name))
        } icon: {
            Image(systemName: item.icon)
                .foregroundStyle(item.color)
        }
        .tag(item)
        .macTooltip(LocalizedStringKey(item.subtitle))
        .contextMenu {
            Button(
                isFavorite ? LocalizedStringKey("Remove from Favorites") : LocalizedStringKey("Add to Favorites"),
                systemImage: isFavorite ? "star.slash" : "star",
                action: toggleFavorite
            )
        }
    }
}
