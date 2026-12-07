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
//  PowerConsumption.swift
//  DailyToolbox
//
//  Created by Marcus Deuß on 18.04.20.
//  Copyright © 2020 Marcus Deuß. All rights reserved.
//

import Foundation

/// Electricity cost and energy use of a device.
///
/// All periods use the same calendar basis, so cost and energy always match:
/// a year has 365 days and a month is one twelfth of a year (about 30.4 days).
struct PowerConsumption {

    static let daysPerYear = 365.0
    static let monthsPerYear = 12.0

    /// Power draw of the device in watts.
    let watt: Double
    /// Hours the device is used per day (0–24).
    let hours: Double
    /// Price per kWh, e.g. 0.30 for 30 ct/kWh.
    let cost: Double

    var dailyKwh: Double { watt * hours / 1000.0 }
    var yearlyKwh: Double { dailyKwh * Self.daysPerYear }
    var monthlyKwh: Double { yearlyKwh / Self.monthsPerYear }

    var computeDailyCost: Double { dailyKwh * cost }
    var computeYearlyCost: Double { yearlyKwh * cost }
    var computeMonthlyCost: Double { monthlyKwh * cost }

    /// All values for display, taken from the same calculation.
    var results: PowerResults {
        PowerResults(daily: computeDailyCost,
                     monthly: computeMonthlyCost,
                     yearly: computeYearlyCost,
                     dailyKwh: dailyKwh,
                     monthlyKwh: monthlyKwh,
                     yearlyKwh: yearlyKwh)
    }
}
