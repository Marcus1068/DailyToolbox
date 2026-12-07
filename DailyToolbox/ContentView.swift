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
//  ContentView.swift
//  DailyToolbox
//

import SwiftUI

struct ContentView: View {
    @Environment(\.horizontalSizeClass) private var sizeClass
    // Wide windows pre-select the first tool so the detail column is never empty.
    @State private var navigation = ToolNavigation(initialItem: ToolSection.catalogue.first?.items.first)
    // Wide windows show both columns by default.
    @State private var columnVisibility: NavigationSplitViewVisibility = .all
    // Sheets and search requests, shared by the home screen and the menu bar.
    @State private var actions = WindowActions()

    /// Split view on Mac Catalyst (regardless of reported size class) and in
    /// wide windows; a stack in narrow ones. The size class changes while the
    /// app runs, e.g. when an iPhone Duo is folded or unfolded.
    private var useSplitView: Bool {
        #if targetEnvironment(macCatalyst)
        return true
        #else
        return sizeClass != .compact
        #endif
    }

    var body: some View {
        Group {
            // Both layouts read the open tool from `navigation`, so it stays open
            // when the window switches between them.
            if useSplitView {
                // ── Wide: iPad, Mac, unfolded iPhone Duo ─────────────────
                NavigationSplitView(columnVisibility: $columnVisibility) {
                    #if targetEnvironment(macCatalyst)
                    ToolSidebar(navigation: navigation)
                        .navigationSplitViewColumnWidth(min: 200, ideal: 240, max: 320)
                    #else
                    HomeView { item in navigation.select(item) }
                        .navigationSplitViewColumnWidth(min: 340, ideal: 370, max: 420)
                    #endif
                } detail: {
                    if let item = navigation.selectedItem {
                        toolDetailView(for: item)
                            .readableContentWidth()
                            #if targetEnvironment(macCatalyst)
                            // Results can be selected and copied, as in other Mac apps.
                            .textSelection(.enabled)
                            #endif
                    } else {
                        ToolPlaceholder()
                    }
                }
                .navigationSplitViewStyle(.balanced)
            } else {
                // ── Narrow: iPhone, folded iPhone Duo ────────────────────
                NavigationStack(path: $navigation.compactPath) {
                    HomeView { item in navigation.select(item) }
                        .navigationDestination(for: ToolItem.self) { item in
                            toolDetailView(for: item)
                        }
                }
            }
        }
        .modifier(WindowSheets(actions: actions))
        .environment(actions)
        // Lets the menu bar commands act on this window.
        .focusedSceneValue(\.toolNavigation, navigation)
        .focusedSceneValue(\.selectedTool, navigation.selectedItem)
        #if targetEnvironment(macCatalyst)
        // Room for the sidebar and a tool next to it.
        .background(WindowSceneReader { scene in
            scene.sizeRestrictions?.minimumSize = CGSize(width: 760, height: 560)
        })
        #endif
        .focusedSceneValue(\.windowActions, actions)
    }

    @ViewBuilder
    private func toolDetailView(for item: ToolItem) -> some View {
        switch item.segueId {
        case "showPercentage":   PercentageView()
        case "showCurrency":     CurrencyConverterView()
        case "showDecimal":      ConvertNumbersView()
        case "showInterestRate": InterestRateView()
        case "showRoman":        DecimalRomanNumbersView()
        case "showTemp":         TemperatureView()
        case "showPower":        PowerConsumptionView()
        case "showTranslation":  TranslationView()
        case "showUnitConv":     UnitConverterView()
        case "showTipSplitter":  TipSplitterView()
        case "showQRCode":       QRCodeView()
        case "showBarcodeScanner": BarcodeScannerView()
        case "showColorPicker":  ColorPickerView()
        case "showAreaVolume":   AreaVolumeView()
        case "showOhmsLaw":      OhmsLawView()
        case "showLoan":         LoanCalculatorView()
        case "showBMI":          BMIView()
        case "showStatistics":   StatisticsView()
        case "showFuelCost":     FuelCostView()
        case "showAspectRatio":  AspectRatioView()
        case "showRandomizer":   RandomizerView()
        case "showGermanHolidays": GermanHolidaysView()
        case "showHolidays":     GermanHolidaysView()
        case "showCalendar":     CalendarCalculationView()
        case "showHorizon":      HorizonView()
        case "showSunrise":      SunriseView()
        case "showWindChill":    WindChillView()
        case "showMoonPhase":    MoonPhaseView()
        case "showResistor":     ResistorColorCodeView()
        case "showPeriodicTable": PeriodicTableView()
        case "showBenchmark":    BenchmarkView()
        case "showAbout":        AboutView()
        default:                 ToolPlaceholder()
        }
    }
}

#Preview {
    ContentView()
}
