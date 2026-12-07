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
//  ToolNavigation.swift
//  DailyToolbox
//

import Observation

/// Navigation state shared by the narrow and the wide layout.
///
/// A narrow window (iPhone, folded iPhone Duo) shows a `NavigationStack`, a
/// wide one (iPad, Mac, unfolded iPhone Duo) a `NavigationSplitView`. Both
/// read the open tool from here, so the tool stays open when the window
/// changes between the two, e.g. when an iPhone Duo is folded or unfolded.
@MainActor
@Observable
final class ToolNavigation {

    /// Tool shown in the wide layout's detail column, and the one the narrow
    /// layout shows when `isShowingTool` is true.
    private(set) var selectedItem: ToolItem?

    /// Whether the narrow layout shows the selected tool in front of the catalogue.
    private(set) var isShowingTool = false

    /// - Parameter initialItem: tool pre-selected for the detail column, so a
    ///   wide window never shows an empty detail column. A narrow window still
    ///   starts on the catalogue.
    init(initialItem: ToolItem? = nil) {
        selectedItem = initialItem
    }

    /// Opens a tool in either layout.
    func select(_ item: ToolItem) {
        selectedItem = item
        isShowingTool = true
    }

    /// Shows the catalogue in the narrow layout. The wide layout always
    /// shows it, and keeps the selected tool in the detail column.
    func showCatalogue() {
        isShowingTool = false
    }

    /// Stack path for the narrow layout: the open tool, or empty for the catalogue.
    /// Setting it handles the back button and swipe-back.
    var compactPath: [ToolItem] {
        get {
            guard isShowingTool, let selectedItem else { return [] }
            return [selectedItem]
        }
        set {
            if let item = newValue.last {
                select(item)
            } else {
                isShowingTool = false
            }
        }
    }
}
