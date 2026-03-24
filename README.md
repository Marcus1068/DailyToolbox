# DailyToolbox

A collection of everyday utility tools for iPhone, iPad, and Mac (Catalyst), built entirely with SwiftUI and the iOS 26 Liquid Glass design system.

## Tools

### Numbers
| Tool | Description |
|------|-------------|
| Percentage | Base & rate calculations |
| Currency | Live exchange rates |
| Number Bases | Hex · Dec · Bin converter |
| Interest Rate | Compound & simple interest |
| Roman Numerals | Bi-directional Dec ↔ Roman |
| Loan Calculator | Monthly payment & total interest |
| BMI Calculator | BMI · BMR · Ideal weight |
| Statistics | Mean · Median · Standard deviation |

### Conversions
| Tool | Description |
|------|-------------|
| Temperature | °C · °F · K |
| Unit Converter | Length · Weight · Volume · Speed |
| Power | Watts & electricity cost |
| Translation | Dictionary lookup via dict.leo.org |
| Color Picker | HEX · RGB · HSB · CMYK |
| Area & Volume | Shapes & formulas |
| Aspect Ratio | Scale & ratio calculator |

### Science
| Tool | Description |
|------|-------------|
| Moon Phase | Lunar cycle & illumination |
| Resistor Color Code | 4-band & 5-band decoder |
| Ohm's Law | V · I · R · P calculator |
| Periodic Table | 118 elements · Groups & periods |

### Tools
| Tool | Description |
|------|-------------|
| Holidays | Public holidays for DE · AT · CH · FR · IT · DK |
| Fuel Cost | Trip consumption & price calculator |
| Randomizer | Coin · Dice · Number · List |
| Tip Splitter | Bill & tip per person |
| QR Code | URL · Text · WiFi · Contact generator |
| Barcode Scanner | EAN · QR · Code 128 |
| Calendar | Date difference & calculations |
| Horizon | Visibility range from elevation |
| Sunrise & Sunset | Solar times & golden hour |
| Wind Chill | Feels-like temperature & heat index |
| Benchmark | Device CPU speed test |

## Features

- **Favorites** — long-press any tool card to pin it to a Favorites section at the top
- **Search** — find tools instantly from the navigation bar
- **Appearance** — Light, Dark, or System mode, selectable in the About screen
- **Localization** — full string catalog with multi-language support (English, German, French, Italian, Spanish, Danish)
- **Mac Catalyst** — runs natively on macOS via Catalyst with a menu bar
- **Input persistence** — key inputs (currency selection, QR code content, holiday region) are remembered across launches

## Requirements

- iOS 26.0+ / macOS (via Catalyst)
- Xcode 26+
- Swift 6.2+

## Architecture

```
DailyToolboxApp     @main SwiftUI app entry point
ContentView         Root navigation (NavigationSplitView on iPad/Mac, NavigationStack on iPhone)
MasterView          Home grid — ToolItem / ToolSection catalogue
*View.swift         One file per tool screen
AppDelegate         iCloud KV store + Mac Catalyst menu bar
MenuController      Mac Catalyst menu bar (macCatalyst only)
Global              App-wide constants
MyExtensions        Bundle, Date, Array, Locale helpers
```

## Building

Open `DailyToolbox.xcodeproj` in Xcode and run the **DailyToolbox** scheme on your device or simulator.

## License

Apache License 2.0 — © 2020–2026 Marcus Deuß  
<https://github.com/Marcus1068/DailyToolbox>
