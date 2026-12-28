<p align="center">
  <img src="docs/assets/branding/hero.png" alt="DigidonSmooth dock and Smooth Five settings" width="100%">
</p>

<p align="center"><a href="README.md">Русский</a> · <a href="README.en.md">English</a></p>

<p align="center">
  <a href="https://github.com/damet-dev/DigidonSmooth/releases/latest"><img src="https://img.shields.io/github/v/release/damet-dev/DigidonSmooth?label=Release&color=8b82f8" alt="Latest release"></a>
  <img src="https://img.shields.io/badge/Windows-11%20x64-537ed5" alt="Windows 11 x64">
  <img src="https://img.shields.io/badge/License-GPLv3-6355ac" alt="GPLv3">
  <img src="https://img.shields.io/badge/Language-Rust-dea584" alt="Rust">
</p>

<h1 align="center">DigidonSmooth</h1>
<p align="center">A smoother desktop rhythm</p>
<p align="center"><a href="https://github.com/damet-dev/DigidonSmooth/releases/latest"><strong>↓ Download the latest release</strong></a></p>
<p align="center">
  <a href="#features">Features</a> · <a href="#gallery">Gallery</a> · <a href="#installation">Installation</a> · <a href="#quick-start">Quick start</a> · <a href="#faq">FAQ</a>
</p>

<p align="center"><img src="docs/assets/screenshots/dock.png" alt="DigidonSmooth dock panels" width="100%"></p>

## About

DigidonSmooth is a customizable dock for Windows 11. It brings app launching, system indicators and quick tools together in compact panels. The island displays reminders, timers and media controls when a player provides media information to Windows.

Built in Rust on top of [Smooth by fursonek](https://github.com/fursonek/smooth). DigidonSmooth is independently maintained and is not affiliated with Microsoft.

## Features

### Panels and Smooth Five

<img src="docs/assets/screenshots/settings-five.png" alt="Smooth Five panel editor" width="720">

The editor previews the selected panel. Adjust widths, spacing and block order to fit your screen. For example, make the island smaller to leave more room for apps. In Panels, drag rows by their names and lock the layout when finished.

### Island and media

<img src="docs/assets/screenshots/palm.png" alt="Island with track controls" width="414">

The island shows a track and playback controls when a media session is available. Hover for controls and use the mouse wheel to change volume. In Island settings, keep only the palm or add a reminder up to three lines long.

<details>
<summary>Island settings</summary>
<img src="docs/assets/screenshots/island-settings.png" alt="Island settings" width="600">
</details>

### Appearance

<img src="docs/assets/screenshots/palette.png" alt="Accent color picker" width="510">

Open Appearance → Accent color and select the rainbow swatch. The picker supports HEX, RGB and HSL. Select Apply to save the color.

<details>
<summary>Light theme</summary>
<img src="docs/assets/screenshots/settings-light.png" alt="Smooth Five in light theme" width="720">
</details>

### Quick system tools

<img src="docs/assets/screenshots/quick.png" alt="Quick system settings" width="420">

Open the system block on the dock for network, Bluetooth, sound and power controls. Quick settings include brightness and volume sliders. For example, expand sound to adjust individual app volumes.

<details>
<summary>Low battery alerts</summary>
<img src="docs/assets/screenshots/charge.png" alt="Mouse battery warning" width="380">
<p>Enable Bluetooth and HID polling in Notifications. An alert appears below 15% when the device reports its battery level.</p>
</details>

### Calendar and clocks

<img src="docs/assets/screenshots/months.png" alt="Calendar month picker" width="480">

<img src="docs/assets/screenshots/alarm.png" alt="Clock tools and alarm" width="480">

Select the date to open the calendar, then select the month name to choose a month and year. The island provides alarms, a timer and a stopwatch. For example, set a timer for a work break. Keep the app running to receive the signal.

<details>
<summary>Clock panel</summary>
<img src="docs/assets/screenshots/time-only.png" alt="Clock panel" width="300">
</details>

### Weather

<img src="docs/assets/screenshots/weather.png" alt="Weather forecast" width="450">

Select weather, choose a day and scroll through the hours. Add cities under Weather and accounts. Right-click weather for links to external services for the selected city. The built-in forecast uses Open-Meteo.

### Downloads

<img src="docs/assets/screenshots/fan.png" alt="Recent downloads fan" width="414">

Left-click the downloads icon to open the folder, or right-click to see recent files in a fan. Set the folder in Smooth Five. Progress depends on download information available from a supported browser.

<img src="docs/assets/screenshots/transfer.png" alt="Download progress on the dock" width="440">

### Temporary shelf

<img src="docs/assets/screenshots/shelf.png" alt="Temporary shelf window" width="480">

Press **Win+Shift+V** to open the shelf for temporary files and text. Drag items into the window to keep them close at hand. Clearing the shelf removes its copies and leaves the original files in place.

## Gallery

Images show the app interface with demo data, rendered using its built-in preview mode.

| Island | Calendar | Downloads |
| --- | --- | --- |
| <img src="docs/assets/screenshots/palm.png" alt="Island" width="250"> | <img src="docs/assets/screenshots/date-only.png" alt="Date" width="250"> | <img src="docs/assets/screenshots/fan.png" alt="Downloads" width="250"> |
| Weather | App list | Settings |
| <img src="docs/assets/screenshots/weather.png" alt="Weather" width="250"> | <img src="docs/assets/screenshots/list-start.png" alt="App list" width="250"> | <img src="docs/assets/screenshots/settings-five.png" alt="Settings" width="250"> |

## Installation

Windows 11 x64 is required. Open the [latest release](https://github.com/damet-dev/DigidonSmooth/releases/latest) and download the Island 2 ZIP. Exit any running copy through its menu, extract the archive to a separate folder and run `DigidonSmooth.exe`.

You can leave the old folder in place when updating. Builds share settings. To back them up, use General → Settings management to export them.

## Quick start

1. Open settings using the gear on the dock.
2. In Smooth Five, select a panel and adjust its width.
3. In Panels, arrange the layout and lock it when finished.
4. Use **Win+Shift+V** to open the temporary shelf.

## FAQ

**Why is no track shown?** The player must publish a Windows media session. Check that playback and media controls work in the player.

**Why is there no download percentage?** The app needs the total size and progress. When the size is unknown, an arc is shown. The indicator is hidden when no recognized download is active.

**How do I uninstall?** Exit the dock and run `Uninstall-Dock.bat` from the extracted build. It also removes shared local data, including notes and history. Save anything important first. Use `Uninstall-Dock.bat --check` to inspect without deleting.

**Where are older versions?** Browse [all releases](https://github.com/damet-dev/DigidonSmooth/releases). The [Island 2 notes](docs/island-2-notes.md) contain detailed changes in Russian.

## Development

The project uses Rust and Windows APIs. Building requires Windows, Rust 1.90 or newer and the linker tools for your Rust toolchain. From the source root, run

```powershell
cargo build --release --locked -p smooth-shell
cargo test --locked --workspace
```

The executable is written to `target/release`. Source code is available in the release archives and this repository.

## Feedback and license

Report bugs or suggest improvements in [Issues](https://github.com/damet-dev/DigidonSmooth/issues). Include your Windows version, build version and steps to reproduce the issue.

Licensed under GNU GPL v3. See [LICENSE](LICENSE). Thanks to [Smooth's author](https://github.com/fursonek/smooth) and the upstream contributors.

<p align="center"><a href="#">Back to top ↑</a></p>
