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
//  Global.swift
//  DailyToolbox
//
//  Created by Marcus Deuß on 23.04.20.
//  Copyright © 2020 Marcus Deuß. All rights reserved.
//


import Foundation

enum Global {
    static let emailAdr  = "mdeuss+dailytoolbox@gmail.com"
    static let keyCostWatt = "costWatt"

    /// Support page (SUPPORT.md in the GitHub repository), also used as the App Store support URL.
    static let supportURL = URL(string: "https://github.com/Marcus1068/DailyToolbox/blob/master/SUPPORT.md")
    /// Privacy policy (PRIVACY.md in the GitHub repository), also used as the App Store privacy URL.
    static let privacyURL = URL(string: "https://github.com/Marcus1068/DailyToolbox/blob/master/PRIVACY.md")
}
