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
//  WindowSceneReader.swift
//  DailyToolbox
//

#if targetEnvironment(macCatalyst)
import SwiftUI
import UIKit

/// Hands the window scene its view is shown in to `onScene`, so a Mac
/// window can set what SwiftUI has no API for, such as its size limits.
///
/// Use it as a background: it draws nothing.
struct WindowSceneReader: UIViewRepresentable {

    let onScene: (UIWindowScene) -> Void

    func makeUIView(context: Context) -> ReaderView {
        ReaderView(onScene: onScene)
    }

    func updateUIView(_ uiView: ReaderView, context: Context) {}

    /// Calls `onScene` when it is added to a window.
    final class ReaderView: UIView {
        private let onScene: (UIWindowScene) -> Void

        init(onScene: @escaping (UIWindowScene) -> Void) {
            self.onScene = onScene
            super.init(frame: .zero)
            isUserInteractionEnabled = false
        }

        @available(*, unavailable)
        required init?(coder: NSCoder) {
            fatalError("init(coder:) is not supported")
        }

        override func didMoveToWindow() {
            super.didMoveToWindow()
            if let scene = window?.windowScene {
                onScene(scene)
            }
        }
    }
}
#endif
