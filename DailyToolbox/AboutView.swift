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
//  AboutView.swift
//  DailyToolbox
//
//  Created by Marcus Deuß on 23.04.20.
//  Copyright © 2020 Marcus Deuß. All rights reserved.
//

import SwiftUI

// MARK: - About View

struct AboutView: View {

    @Environment(\.openURL) private var openURL
    @State private var showMailUnavailable = false
    @AppStorage("app.appearanceMode") private var appearanceModeRaw: String = AppearanceMode.system.rawValue

    private var appearanceMode: AppearanceMode {
        get { AppearanceMode(rawValue: appearanceModeRaw) ?? .system }
        nonmutating set { appearanceModeRaw = newValue.rawValue }
    }

    private var appVersion: String {
        "Version \(Bundle.main.appVersionWithBuild)"
    }

    private var deviceInfo: String {
        let v = ProcessInfo.processInfo.operatingSystemVersion
        return "iOS \(v.majorVersion).\(v.minorVersion).\(v.patchVersion)"
    }

    private var mailURL: URL? {
        let appName = Bundle.main.appName.isEmpty ? "DailyToolbox" : Bundle.main.appName
        let version = Bundle.main.appVersion
        let osVer   = ProcessInfo.processInfo.operatingSystemVersion
        let os      = "iOS \(osVer.majorVersion).\(osVer.minorVersion).\(osVer.patchVersion)"

        let subject = "\(appName) \(version) Feedback"
        let body    = """
            My feedback / suggestion:

            ---
            App: \(appName) \(Bundle.main.appVersionWithBuild)
            System: \(os)
            """

        var components = URLComponents()
        components.scheme = "mailto"
        components.path   = Global.emailAdr
        components.queryItems = [
            URLQueryItem(name: "subject", value: subject),
            URLQueryItem(name: "body",    value: body)
        ]
        return components.url
    }

    // MARK: Body

    var body: some View {
        ZStack {
            background
            GlassEffectContainer {
                ScrollView {
                    VStack(spacing: 28) {
                        heroSection
                        tipsCard
                        infoCard
                        appearanceCard
                        actionButtons
                    }
                    .padding(.horizontal, 20)
                    .padding(.vertical, 28)
                }
            }
        }
        .navigationTitle("About")
        .navigationBarTitleDisplayMode(.inline)
        .toolbarColorScheme(.dark, for: .navigationBar)
        .alert("Mail Not Available", isPresented: $showMailUnavailable) {
            Button("Copy Address") {
                copyToPasteboard(Global.emailAdr)
            }
            Button("OK", role: .cancel) {}
        } message: {
            Text("No mail app is configured on this device.\n\nYou can reach us at:\n\(Global.emailAdr)")
        }
    }

    // MARK: - Background

    private var background: some View {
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

    // MARK: - Hero Section

    private var heroSection: some View {
        VStack(spacing: 18) {
            Image("about Icon")
                .resizable()
                .scaledToFit()
                .frame(width: 116, height: 116)
                .clipShape(RoundedRectangle(cornerRadius: 26))
                .overlay {
                    RoundedRectangle(cornerRadius: 26)
                        .strokeBorder(
                            LinearGradient(
                                colors: [Color.primary.opacity(0.65), Color.primary.opacity(0.10)],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            ),
                            lineWidth: 1.2
                        )
                }
                .shadow(color: Color(red: 0.15, green: 0.35, blue: 1.0).opacity(0.55),
                        radius: 28, x: 0, y: 14)

            VStack(spacing: 6) {
                Text("DailyToolbox")
                    .font(.system(size: 34, weight: .bold, design: .rounded))
                    .foregroundStyle(Color.primary)

                Text(appVersion)
                    .font(.subheadline.weight(.medium))
                    .foregroundStyle(Color.primary.opacity(0.75))

                Text(deviceInfo)
                    .font(.caption)
                    .foregroundStyle(Color.primary.opacity(0.55))
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 12)
            }
        }
        .padding(.top, 8)
    }

    // MARK: - Tips Card

    private var tipsCard: some View {
        #if targetEnvironment(macCatalyst)
        let favTip = LocalizedStringKey("favorites.tip.mac")
        #else
        let favTip = LocalizedStringKey("favorites.tip.ios")
        #endif
        return VStack(alignment: .leading, spacing: 12) {
            Label("Tips & Tricks", systemImage: "lightbulb.fill")
                .font(.footnote.weight(.semibold))
                .foregroundStyle(Color.primary.opacity(0.90))

            Divider()
                .overlay(Color.primary.opacity(0.18))

            tipRow(
                icon: "star.fill",
                iconColor: .yellow,
                text: favTip
            )
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(18)
        .glassEffect(.regular, in: RoundedRectangle(cornerRadius: 22))
    }

    @ViewBuilder
    private func tipRow(icon: String, iconColor: Color, text: LocalizedStringKey) -> some View {
        HStack(alignment: .top, spacing: 12) {
            Image(systemName: icon)
                .font(.system(size: 15, weight: .semibold))
                .foregroundStyle(iconColor)
                .shadow(color: iconColor.opacity(0.55), radius: 4)
                .frame(width: 22)
            Text(text)
                .font(.footnote)
                .foregroundStyle(Color.primary.opacity(0.78))
                .fixedSize(horizontal: false, vertical: true)
        }
    }

    // MARK: - Appearance Card

    private var appearanceCard: some View {
        VStack(alignment: .leading, spacing: 14) {
            Label("Appearance", systemImage: "paintbrush.fill")
                .font(.footnote.weight(.semibold))
                .foregroundStyle(Color.primary.opacity(0.90))

            Divider().overlay(Color.primary.opacity(0.18))

            HStack(spacing: 8) {
                ForEach(AppearanceMode.allCases, id: \.self) { mode in
                    let selected = appearanceMode == mode
                    Button {
                        withAnimation(.spring(response: 0.25)) {
                            appearanceModeRaw = mode.rawValue
                        }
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
                }
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(18)
        .glassEffect(.regular, in: RoundedRectangle(cornerRadius: 22))
    }

    // MARK: - Info Card

    private var infoCard: some View {
        VStack(alignment: .leading, spacing: 12) {
            Label("© 2020–2026 Marcus Deuß", systemImage: "c.circle")
                .font(.footnote.weight(.semibold))
                .foregroundStyle(Color.primary.opacity(0.90))

            Divider()
                .overlay(Color.primary.opacity(0.18))

            Label("Apache License 2.0", systemImage: "doc.text")
                .font(.footnote)
                .foregroundStyle(Color.primary.opacity(0.72))

            Button {
                openURL(URL(string: "https://github.com/Marcus1068/DailyToolbox")!)
            } label: {
                Label("Open Source on GitHub", systemImage: "chevron.left.forwardslash.chevron.right")
                    .font(.footnote)
                    .foregroundStyle(Color(red: 0.20, green: 0.50, blue: 1.0))
            }
            .buttonStyle(.plain)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(18)
        .glassEffect(.regular, in: RoundedRectangle(cornerRadius: 22))
    }

    // MARK: - Action Buttons

    private var actionButtons: some View {
        VStack(spacing: 12) {
            actionRow(
                icon: "envelope.fill",
                iconColor: Color(red: 0.25, green: 0.65, blue: 1.0),
                title: "Send Feedback",
                subtitle: "Questions, ideas or bug reports"
            ) {
                guard let url = mailURL else { showMailUnavailable = true; return }
                openURL(url) { accepted in
                    if !accepted { showMailUnavailable = true }
                }
            }

            actionRow(
                icon: "questionmark.circle.fill",
                iconColor: Color(red: 0.30, green: 0.80, blue: 0.55),
                title: "Support",
                subtitle: "Help, FAQ and contact"
            ) {
                if let url = Global.supportURL { openURL(url) }
            }

            actionRow(
                icon: "hand.raised.fill",
                iconColor: Color(red: 0.70, green: 0.45, blue: 1.0),
                title: "Privacy Policy",
                subtitle: "No tracking, no ads, no account"
            ) {
                if let url = Global.privacyURL { openURL(url) }
            }
        }
    }

    @ViewBuilder
    private func actionRow(
        icon: String,
        iconColor: Color,
        title: LocalizedStringKey,
        subtitle: LocalizedStringKey,
        action: @escaping () -> Void
    ) -> some View {
        Button(action: action) {
            HStack(spacing: 16) {
                ZStack {
                    Circle()
                        .fill(iconColor.opacity(0.22))
                        .frame(width: 46, height: 46)
                    Image(systemName: icon)
                        .font(.system(size: 19, weight: .semibold))
                        .foregroundStyle(iconColor)
                }

                VStack(alignment: .leading, spacing: 2) {
                    Text(title)
                        .font(.body.weight(.semibold))
                        .foregroundStyle(Color.primary)
                    Text(subtitle)
                        .font(.caption)
                        .foregroundStyle(Color.primary.opacity(0.58))
                        .multilineTextAlignment(.leading)
                }

                Spacer()

                Image(systemName: "chevron.right")
                    .font(.caption.weight(.bold))
                    .foregroundStyle(Color.primary.opacity(0.35))
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 14)
        }
        .buttonStyle(.glass)
    }

    // UIPasteboard is available via SwiftUI's implicit UIKit import —
    // no explicit 'import UIKit' needed in this file.
    private func copyToPasteboard(_ string: String) {
        UIPasteboard.general.string = string
    }
}

// MARK: - Preview

#Preview {
    NavigationStack {
        AboutView()
    }
}

