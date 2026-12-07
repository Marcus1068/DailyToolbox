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
//  DailyToolboxApp.swift
//  DailyToolbox
//

import SwiftUI

@main
struct DailyToolboxApp: App {
    @UIApplicationDelegateAdaptor(AppDelegate.self) var appDelegate
    // App-wide, not per window: a window opened later (⌘N, iPad) starts
    // without the splash. Mac apps don't show one at all.
    #if targetEnvironment(macCatalyst)
    @State private var showSplash = false
    #else
    @State private var showSplash = true
    #endif
    @AppStorage("app.appearanceMode") private var appearanceModeRaw: String = AppearanceMode.system.rawValue

    /// Window group of the Mac settings window.
    static let settingsWindowID = "settings"

    private var appearanceMode: AppearanceMode {
        AppearanceMode(rawValue: appearanceModeRaw) ?? .system
    }

    var body: some Scene {
        WindowGroup {
            ZStack {
                ContentView()
                    .opacity(showSplash ? 0 : 1)

                if showSplash {
                    SplashView { showSplash = false }
                        .transition(.opacity)
                        .zIndex(1)
                }
            }
            .animation(.easeInOut(duration: 0.5), value: showSplash)
            // Runs for every new window too (iPad, Mac), so each one gets the style.
            .onChange(of: appearanceModeRaw, initial: true) {
                appearanceMode.apply()
            }
        }
        .commands {
            DailyToolboxCommands()
        }

        #if targetEnvironment(macCatalyst)
        // Settings get their own window on the Mac, like other Mac apps.
        // Opened with a fixed value, so ⌘, brings an open one to the front
        // instead of opening another.
        WindowGroup(id: Self.settingsWindowID, for: String.self) { _ in
            NavigationStack {
                SettingsView()
            }
            .background(WindowSceneReader { scene in
                let size = CGSize(width: 460, height: 300)
                scene.sizeRestrictions?.minimumSize = size
                scene.sizeRestrictions?.maximumSize = size
            })
            .onChange(of: appearanceModeRaw, initial: true) {
                appearanceMode.apply()
            }
        }
        #endif
    }
}
