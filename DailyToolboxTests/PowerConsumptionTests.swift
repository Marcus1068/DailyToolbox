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
//  DailyToolboxTests.swift
//  DailyToolboxTests
//
//  Created by Marcus Deuß on 14.02.20.
//  Copyright © 2020 Marcus Deuß. All rights reserved.
//

import Testing
@testable import DailyToolbox

struct PowerConsumptionTests {

    /// 120 W for 1 h/day at 0.30 €/kWh — the example from the bug report.
    private let tv = PowerConsumption(watt: 120, hours: 1, cost: 0.30)

    @Test func dailyValues() {
        #expect(abs(tv.dailyKwh - 0.12) < 1e-9)
        #expect(abs(tv.computeDailyCost - 0.036) < 1e-9)
    }

    @Test func yearUsesSameDaysForCostAndEnergy() {
        #expect(abs(tv.yearlyKwh - 43.8) < 1e-9)
        #expect(abs(tv.computeYearlyCost - 13.14) < 1e-9)
        #expect(abs(tv.computeYearlyCost - tv.yearlyKwh * tv.cost) < 1e-9)
    }

    @Test func monthIsOneTwelfthOfYear() {
        #expect(abs(tv.monthlyKwh * 12 - tv.yearlyKwh) < 1e-9)
        #expect(abs(tv.computeMonthlyCost * 12 - tv.computeYearlyCost) < 1e-9)
        #expect(abs(tv.computeMonthlyCost - tv.monthlyKwh * tv.cost) < 1e-9)
    }

    @Test func resultsMatchProperties() {
        let results = tv.results
        #expect(results.daily == tv.computeDailyCost)
        #expect(results.monthly == tv.computeMonthlyCost)
        #expect(results.yearly == tv.computeYearlyCost)
        #expect(results.dailyKwh == tv.dailyKwh)
        #expect(results.monthlyKwh == tv.monthlyKwh)
        #expect(results.yearlyKwh == tv.yearlyKwh)
    }

    @Test func zeroUsageCostsNothing() {
        let off = PowerConsumption(watt: 120, hours: 0, cost: 0.30)
        #expect(off.results.yearly == 0)
        #expect(off.results.yearlyKwh == 0)
    }
}
