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
//  ToolSearch.swift
//  DailyToolbox
//

import Foundation

/// Finds tools whose localized name or subtitle contains the search text.
/// Used by the home screen and the Mac sidebar.
enum ToolSearch {

    /// Matching tools in catalogue order; empty for an empty query.
    /// Ignores case and diacritics, as the system search does.
    static func results(for query: String, in catalogue: [ToolSection] = ToolSection.catalogue) -> [ToolItem] {
        let query = query.trimmingCharacters(in: .whitespaces)
        guard !query.isEmpty else { return [] }
        return catalogue.flatMap(\.items).filter { item in
            NSLocalizedString(item.name, comment: "").localizedStandardContains(query)
                || NSLocalizedString(item.subtitle, comment: "").localizedStandardContains(query)
        }
    }
}
