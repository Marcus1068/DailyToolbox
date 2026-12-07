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
//  MacTooltip.swift
//  DailyToolbox
//

import SwiftUI

extension View {

    /// Shows `text` as a tooltip when the pointer rests on the view on the Mac.
    ///
    /// Does nothing on iPhone and iPad: there `help` only adds a VoiceOver
    /// hint, which would repeat the button's label.
    func macTooltip(_ text: LocalizedStringKey) -> some View {
        #if targetEnvironment(macCatalyst)
        help(text)
        #else
        self
        #endif
    }
}
