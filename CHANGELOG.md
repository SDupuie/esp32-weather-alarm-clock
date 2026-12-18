# Changelog

## Unreleased

## [1.3.0] - 2026-12-17

**ESP32-P4 revision 3.x support and brightness controls**

### Features

- Install firmware on ESP32-P4 revisions 1.x and 3.x from the same Chrome installer. It detects the chip revision and checks the matching downloads before writing.
- Adjust Day and Night brightness from 0% to 100%. At 0%, the backlight stays on at 20% on 1.x boards and 4% on 3.x boards.

### Changed

- New clocks default to 80% Day and 10% Night brightness. Updates keep saved percentages, which may look brighter on the new scale.
- The installer requests sleep protection while visible and waits for the USB port to close when you stop device logs.

See the [user guide](README.md) for current features and source credits. Product behavior is defined in [the architecture](docs/architecture.md).

## [1.2.0] - 2026-11-14

**Night Shift brightness boost**

### Features

- During Night Shift, touch the screen to raise brightness to 50% if your saved Night brightness is lower. The screen starts fading back five seconds after the last touch.
- Keep the boost while an alarm rings or is snoozed. After dismissal, the screen fades back once any remaining touch time ends.

### Changed

- Document Orbit case mounting hardware.

See the [user guide](README.md) for current features and source credits. Product behavior is defined in [the architecture](docs/architecture.md).

## [1.1.0] - 2026-10-25

**Clock controls, screen timers and display refinements**

### Features

- Start or stop Sound Machine directly from either clock face's speaker icon using the saved sound, volume and sleep timer.
- Return Settings, Display, Alarm and Sound Machine menus to the clock after 15 seconds without touch. Device Setup and its menus stay open. Unsaved edits are discarded; applied choices, playback and submitted saves continue.
- Return Messages, Forecast and Radar to the clock after 60 seconds without touch, without marking messages read.

### Changed

- Center the time digits independently of AM/PM on Day Digital and Ringing, Snoozed and Dismissed screens.
- Enlarge the main Forecast heading from 24px to 32px, keeping its weight and horizontal centering.

### Fixed

- Correct AM/PM placement in the official Ringing and Dismissed mockups.

See the [user guide](README.md) for current features and source credits. Product behavior is defined in [the architecture](docs/architecture.md).

## [1.0.0] - 2026-10-21

**Weather alarm clock for the Waveshare ESP32-P4**

### Features

- Analog and digital clock faces with Day and Night appearances.
- One-time and repeating alarms with sound previews, Snooze, Slide to Dismiss and restart recovery.
- Sound Machine with nine looping recordings, three generated noises, independent volume and sleep timers.
- Current weather and five-day forecasts from Open-Meteo or Visual Crossing.
- Full-screen U.S. Radar with a 75-mile coverage diameter and six-frame playback, plus official NWS watches and warnings for covered locations.
- Night Shift with fixed or sunset-to-sunrise scheduling, separate Day/Night brightness and gradual transitions.
- Optional battery-backed DS3231 clock for timekeeping through power interruptions.
- Touchscreen settings, Wi-Fi setup and household messaging from a phone or computer.
- Chrome installation, source-build instructions and printable Orbit enclosure files.

Inspired by [Round Weather Display](https://github.com/Canterrain/round-weather-display) by Josh Hendrickson.

See the [user guide](README.md) for current features and source credits. Product behavior is defined in [the architecture](docs/architecture.md).
