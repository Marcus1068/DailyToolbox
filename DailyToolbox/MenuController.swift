/*

Copyright 2019 Marcus Deuß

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
//  MenuController.swift
//  DailyToolbox
//
//  Created by Marcus Deuß on 09.04.20.
//  Copyright © 2020 Marcus Deuß. All rights reserved.
//

#if targetEnvironment(macCatalyst)
import UIKit

/// Removes the Mac Catalyst menus that SwiftUI's `.commands` can't replace.
///
/// The other menus come from `DailyToolboxCommands`.
@MainActor
class MenuController {
    init(with builder: UIMenuBuilder) {
        // No styled text in the app.
        builder.remove(menu: .format)
        // Frees ⌘F for Tools > Search Tools.
        builder.remove(menu: .find)
        // Duplicate, Move, Rename and Export: the app has no documents.
        builder.remove(menu: .document)
        // The default "DailyToolbox Help" (⌘?) item: the app has no help book,
        // so it only reports that help isn't available. The Help menu keeps
        // the support links from `DailyToolboxCommands`.
        builder.replaceChildren(ofMenu: .help) { children in
            children.filter { element in
                guard let command = element as? UIKeyCommand else { return true }
                return command.input != "?"
            }
        }
    }
}
#endif
