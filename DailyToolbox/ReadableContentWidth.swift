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
//  ReadableContentWidth.swift
//  DailyToolbox
//

import SwiftUI

/// Keeps tool content at a comfortable width in wide windows (iPad, Mac,
/// unfolded iPhone Duo) without touching each tool.
///
/// The extra space becomes horizontal safe-area padding: backgrounds that
/// ignore the safe area still fill the whole column, while scroll content is
/// centered. The width is re-read whenever the window changes size.
struct ReadableContentWidth: ViewModifier {

    /// Widest the content may get, in points.
    static let maxWidth: CGFloat = 720

    @State private var horizontalPadding: CGFloat = 0

    /// Padding on each side that limits `availableWidth` to `maxWidth`.
    static func padding(forAvailableWidth availableWidth: CGFloat, maxWidth: CGFloat = maxWidth) -> CGFloat {
        max(0, (availableWidth - maxWidth) / 2)
    }

    func body(content: Content) -> some View {
        content
            .safeAreaPadding(.horizontal, horizontalPadding)
            .onGeometryChange(for: CGFloat.self) { proxy in
                proxy.size.width
            } action: { width in
                horizontalPadding = Self.padding(forAvailableWidth: width)
            }
    }
}

extension View {
    /// Limits content to a readable width in wide windows; see `ReadableContentWidth`.
    func readableContentWidth() -> some View {
        modifier(ReadableContentWidth())
    }
}
