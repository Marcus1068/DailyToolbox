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
//  AppearanceMode.swift
//  DailyToolbox
//

import SwiftUI
import UIKit

/// The app's color scheme setting, stored under the "app.appearanceMode" key.
/// The raw values are persisted, so the case names must not change.
enum AppearanceMode: String, CaseIterable {
    case system
    case light
    case dark

    /// Style the app's windows are forced to; `.unspecified` follows the system.
    var interfaceStyle: UIUserInterfaceStyle {
        switch self {
        case .system: .unspecified
        case .light:  .light
        case .dark:   .dark
        }
    }

    /// Applies this mode to every window of the app.
    ///
    /// Set on the windows rather than with `preferredColorScheme`: after
    /// switching from Light or Dark back to System, `preferredColorScheme(nil)`
    /// leaves sheets presented later in the old style until the app restarts.
    /// Sheets take the style from their window, so this keeps them in step.
    @MainActor
    func apply() {
        // Without animation: an animated switch from light to dark leaves an
        // open sheet's glass layers stuck, so the sheet stops redrawing.
        UIView.performWithoutAnimation {
            for case let scene as UIWindowScene in UIApplication.shared.connectedScenes {
                for window in scene.windows {
                    window.overrideUserInterfaceStyle = interfaceStyle
                }
            }
        }
    }

    var label: LocalizedStringKey {
        switch self {
        case .system: "System"
        case .light:  "Light"
        case .dark:   "Dark"
        }
    }

    var icon: String {
        switch self {
        case .system: "circle.lefthalf.filled"
        case .light:  "sun.max.fill"
        case .dark:   "moon.fill"
        }
    }
}
