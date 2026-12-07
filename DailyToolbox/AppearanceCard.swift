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
//  AppearanceCard.swift
//  DailyToolbox
//

import SwiftUI

/// Picks the app's appearance (System, Light, Dark).
///
/// Stored under the same key that `DailyToolboxApp` observes to style the
/// app's windows, so a change applies at once.
struct AppearanceCard: View {

    @AppStorage("app.appearanceMode") private var appearanceModeRaw: String = AppearanceMode.system.rawValue

    private var appearanceMode: AppearanceMode {
        AppearanceMode(rawValue: appearanceModeRaw) ?? .system
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            Label("Appearance", systemImage: "paintbrush.fill")
                .font(.footnote.weight(.semibold))
                .foregroundStyle(Color.primary.opacity(0.90))

            Divider().overlay(Color.primary.opacity(0.18))

            HStack(spacing: 8) {
                ForEach(AppearanceMode.allCases, id: \.self) { mode in
                    let selected = appearanceMode == mode
                    // No withAnimation: the windows switch style at the same time,
                    // and a second animation on the glass layers stops the sheet redrawing.
                    Button {
                        appearanceModeRaw = mode.rawValue
                    } label: {
                        VStack(spacing: 6) {
                            Image(systemName: mode.icon)
                                .font(.system(size: 18, weight: .semibold))
                                .foregroundStyle(selected ? Color(red: 0.18, green: 0.44, blue: 0.86) : Color.primary.opacity(0.60))
                            Text(mode.label)
                                .font(.caption.weight(.semibold))
                                .foregroundStyle(selected ? .primary : Color.primary.opacity(0.55))
                        }
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 12)
                        .background(
                            selected
                                ? Color.primary.opacity(0.18)
                                : Color.primary.opacity(0.07),
                            in: RoundedRectangle(cornerRadius: 14)
                        )
                        .overlay(
                            RoundedRectangle(cornerRadius: 14)
                                .strokeBorder(selected ? Color.primary.opacity(0.40) : Color.clear, lineWidth: 1)
                        )
                    }
                    .buttonStyle(.plain)
                    .accessibilityAddTraits(selected ? .isSelected : [])
                }
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(18)
        .glassEffect(.regular, in: RoundedRectangle(cornerRadius: 22))
    }
}
