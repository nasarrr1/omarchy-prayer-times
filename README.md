# Prayer Times

A simple prayer-times widget for [Omarchy](https://omarchy.org/).

Displays the five daily Islamic prayer times for Shebin El-Kom, Egypt, with the next upcoming prayer and a live countdown.

## Features

- Displays Fajr, Dhuhr, Asr, Maghrib, and Isha.
- Shows the next upcoming prayer and its time.
- Live countdown until the next prayer.
- 12-hour time format.
- Automatically calculates tomorrow's Fajr after Isha.
- Native Omarchy bar integration.

## Installation

Install directly through the Omarchy plugin manager:

```bash
omarchy plugin add https://github.com/nasarrr1/omarchy-prayer-times.git --enable
```

## Updating

```bash
omarchy plugin update io.github.nasarrr1.prayer-times
```

## Uninstallation

```bash
omarchy plugin remove io.github.nasarrr1.prayer-times
```

## Location

Prayer times are currently configured for:

**Shebin El-Kom, Menofia, Egypt**

- Latitude: `30.5586`
- Longitude: `31.0100`

And adjustable locations feature to come

## Data Source

Prayer times are retrieved from the [Ummah API](https://ummahapi.com/).

## License

MIT
