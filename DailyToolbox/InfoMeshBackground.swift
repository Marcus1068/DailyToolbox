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
//  InfoMeshBackground.swift
//  DailyToolbox
//

import SwiftUI

/// Blue-violet mesh gradient behind the About and Settings screens.
struct InfoMeshBackground: View {
    var body: some View {
        MeshGradient(
            width: 3, height: 3,
            points: [
                [0.0, 0.0], [0.5, 0.0], [1.0, 0.0],
                [0.0, 0.5], [0.5, 0.5], [1.0, 0.5],
                [0.0, 1.0], [0.5, 1.0], [1.0, 1.0]
            ],
            colors: [
                Color(red: 0.06, green: 0.18, blue: 0.62),
                Color(red: 0.14, green: 0.26, blue: 0.74),
                Color(red: 0.32, green: 0.10, blue: 0.64),
                Color(red: 0.05, green: 0.36, blue: 0.78),
                Color(red: 0.18, green: 0.44, blue: 0.86),
                Color(red: 0.48, green: 0.14, blue: 0.70),
                Color(red: 0.04, green: 0.54, blue: 0.80),
                Color(red: 0.10, green: 0.60, blue: 0.86),
                Color(red: 0.38, green: 0.24, blue: 0.76)
            ]
        )
        .ignoresSafeArea()
    }
}
