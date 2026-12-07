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
//  WindowSheets.swift
//  DailyToolbox
//

import SwiftUI

/// The About and Settings sheets of a window, shown when `WindowActions`
/// asks for them: from the home screen's buttons or from the menu bar.
///
/// Attached to the whole window, so they work with either sidebar.
struct WindowSheets: ViewModifier {

    @Bindable var actions: WindowActions

    func body(content: Content) -> some View {
        content
            .sheet(isPresented: $actions.isShowingAbout) {
                NavigationStack {
                    AboutView()
                        .toolbar {
                            ToolbarItem(placement: .topBarTrailing) {
                                Button("Done") { actions.isShowingAbout = false }
                                    .fontWeight(.semibold)
                            }
                        }
                }
                .presentationDetents([.large, .fraction(0.6)])
                .presentationDragIndicator(.visible)
                .presentationSizing(.page)
            }
            .sheet(isPresented: $actions.isShowingSettings) {
                NavigationStack {
                    SettingsView()
                        .toolbar {
                            ToolbarItem(placement: .topBarTrailing) {
                                Button("Done") { actions.isShowingSettings = false }
                                    .fontWeight(.semibold)
                            }
                        }
                }
                .presentationDetents([.medium, .large])
                .presentationDragIndicator(.visible)
                .presentationSizing(.page)
            }
    }
}
