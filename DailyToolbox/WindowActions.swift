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
//  WindowActions.swift
//  DailyToolbox
//

import Observation

/// Per-window state that both the home screen and the menu bar change:
/// the Settings and About sheets, and requests to focus the tool search.
@MainActor
@Observable
final class WindowActions {

    var isShowingSettings = false
    var isShowingAbout = false

    /// Goes up by one on every request; the home screen focuses its search
    /// field when it changes.
    private(set) var searchRequests = 0

    func showSettings() {
        isShowingAbout = false
        isShowingSettings = true
    }

    func showAbout() {
        isShowingSettings = false
        isShowingAbout = true
    }

    func requestSearch() {
        searchRequests += 1
    }
}
