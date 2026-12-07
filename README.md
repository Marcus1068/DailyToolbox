# DailyToolbox

**30+ everyday calculators, converters and helpers in one app — for iPhone, iPad and Mac.**

Built entirely with SwiftUI and the iOS 26 Liquid Glass design. No accounts, no ads, no tracking.

<p align="center">
  <img src="AppStore/iPhone/en/01-home.png" width="200" alt="Home screen">
  <img src="AppStore/iPhone/en/02-currency.png" width="200" alt="Currency converter">
  <img src="AppStore/iPhone/en/03-holidays.png" width="200" alt="Public holidays">
  <img src="AppStore/iPhone/en/04-periodic-table.png" width="200" alt="Periodic table">
</p>

🌐 Website: <https://marcus1068.github.io/DailyToolbox/> · 🔒 [Privacy Policy](PRIVACY.md)

## Tools

### Numbers
| Tool | What it does |
|------|-------------|
| Percentage | Base value, rate and percentage calculations |
| Currency | Live exchange rates from the European Central Bank |
| Number Bases | Convert between hexadecimal, decimal and binary |
| Interest Rate | Compound and simple interest |
| Roman Numerals | Decimal ↔ Roman, both directions |
| Loan Calculator | Monthly payment, total interest and repayment |
| BMI Calculator | BMI, basal metabolic rate and ideal weight |
| Statistics | Mean, median, mode and standard deviation of a list of numbers |

### Conversions
| Tool | What it does |
|------|-------------|
| Temperature | °C · °F · K |
| Unit Converter | Length, weight, volume and speed |
| Power | Watts to electricity cost per day, month and year |
| Translation | Dictionary lookup via dict.leo.org |
| Color Picker | HEX · RGB · HSB · CMYK |
| Area & Volume | Areas and volumes of common shapes, with formulas |
| Aspect Ratio | Scale dimensions and find ratios |

### Science
| Tool | What it does |
|------|-------------|
| Moon Phase | Current lunar phase, illumination and upcoming full/new moons |
| Resistor Color Code | Decode 4-band and 5-band resistors |
| Ohm's Law | Solve for voltage, current, resistance or power |
| Periodic Table | All 118 elements with groups and periods |

### Everyday
| Tool | What it does |
|------|-------------|
| Holidays | Public holidays for Germany, Austria, Switzerland, France, Italy and Denmark — with bridge-day suggestions and calendar export |
| Fuel Cost | Trip cost from distance, consumption and fuel price |
| Randomizer | Coin flip, dice, random number, pick from a list |
| Tip Splitter | Split a bill and tip between people |
| QR Code | Create QR codes for URLs, text, Wi-Fi and contacts |
| Barcode Scanner | Scan EAN, QR and Code 128, with product lookup via Open Food Facts |
| Calendar | Days between dates, add or subtract time, add events to your calendar |
| Horizon | How far you can see from a given elevation |
| Sunrise & Sunset | Sunrise, sunset and golden hour for your location |
| Wind Chill | Feels-like temperature and heat index |
| Benchmark | Measure your device's CPU speed and compare results |

## Features

- **Favorites** — long-press any tool to pin it to the top
- **Search** — find any tool instantly
- **Appearance** — Light, Dark or System
- **6 languages** — English, German, French, Italian, Spanish and Danish
- **iCloud sync** — some settings (such as your electricity price) sync between your devices via iCloud
- **Mac app** — runs natively on macOS via Mac Catalyst, with a full menu bar
- **Remembers your inputs** — currency selection, QR code content, holiday region and more are kept between launches
- **Privacy first** — no account, no analytics, no ads. See the [Privacy Policy](PRIVACY.md)

## Screenshots

App Store screenshots in English and German for iPhone, iPad and Mac are in [`AppStore/`](AppStore/).

## Requirements

- iOS / iPadOS 26.0 or later
- macOS 26 or later (Mac Catalyst)
- Xcode 26 or later, Swift 6.2

## Architecture

```
DailyToolboxApp     @main SwiftUI app entry point, appearance mode
ContentView         Root navigation (NavigationSplitView on iPad/Mac, NavigationStack on iPhone)
HomeView            Home grid — ToolItem / ToolSection catalogue, favorites, search
*View.swift         One file per tool screen
AppDelegate         iCloud key-value store + Mac Catalyst menu bar
MenuController      Mac Catalyst menu bar (macCatalyst only)
Global              App-wide constants
MyExtensions        Bundle, Date, Array, Locale and Settings helpers
Localizable.xcstrings  String catalog (en, de, fr, it, es, da)
```

## Building

Open `DailyToolbox.xcodeproj` in Xcode and run the **DailyToolbox** scheme (English) or **DailyToolboxDE** scheme (German) on a device, simulator or "My Mac (Mac Catalyst)".

## Versioning & releases

The About screen shows the version and build exactly as set in Xcode (`MARKETING_VERSION` and `CURRENT_PROJECT_VERSION`), e.g. `Version 3.1.0 (91)`.

- Versions use `MAJOR.MINOR.PATCH` (3.0.1 for fixes, 3.1.0 for new features). Each version must be higher than the last.
- The build number only ever goes up by one.
- Each release is tagged `v<version>`, e.g. `v3.0.0`.

`scripts/release.sh` does all of this in one step. It sets the version, bumps the build number, commits, tags, pushes and creates the GitHub release:

```bash
scripts/release.sh 3.0.1              # release notes generated from the commits
scripts/release.sh 3.1.0 notes.md     # release notes from a file
scripts/release.sh --bump-build       # only a new build number, e.g. for another TestFlight upload
```

## License

Apache License 2.0 — © 2020–2026 Marcus Deuß
<https://github.com/Marcus1068/DailyToolbox>
