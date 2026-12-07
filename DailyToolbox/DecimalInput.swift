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
//  DecimalInput.swift
//  DailyToolbox
//

import Foundation

/// Converts decimal numbers between text fields and `Double`.
///
/// Fields show the decimal separator of the user's locale ("0,3" in German,
/// "0.3" in English). Parsing accepts both "," and "." so pasted values and
/// hardware keyboards work too. Values are stored locale-independently with ".".
enum DecimalInput {

    /// Parses user input; accepts "," or "." as decimal separator.
    static func parse(_ text: String) -> Double? {
        Double(storageString(text))
    }

    /// Locale-independent form for storage, e.g. "0.3".
    static func storageString(_ text: String) -> String {
        text.trimmingCharacters(in: .whitespaces).replacing(",", with: ".")
    }

    /// Rewrites input to use the locale's decimal separator, e.g. "0.3" → "0,3" in German.
    static func displayString(_ text: String, locale: Locale = .current) -> String {
        let separator = locale.decimalSeparator ?? "."
        let other = separator == "," ? "." : ","
        return text.replacing(other, with: separator)
    }

    /// Formats a value for a text field: no grouping, up to `maxFractionDigits` decimals.
    static func displayString(_ value: Double, maxFractionDigits: Int = 4, locale: Locale = .current) -> String {
        value.formatted(.number
            .grouping(.never)
            .precision(.fractionLength(0...maxFractionDigits))
            .locale(locale))
    }
}
