# Hairline Disk

A quiet disk temperature readout for the Omarchy bar.

```
[SSD.png] 55° 42°
```

- **Temperature** for all disks with hwmon thermal sensors (NVMe, SATA, SAS).
- **Two hottest drives.** Shows the top two temperatures across all `temp*_input` sensors found under `/sys/class/hwmon/`.
- **Follows your theme.** Colours come from the live Omarchy theme: muted below warning, accent at warning, urgent at critical.
- **Compact width.** No extra padding — the widget takes only the space its text needs.
- **Read-only.** No popup, no click actions.

## Light on resources

- Disk temperatures are read from hwmon (`temp*_input`) once per `interval`.

## Requirements

- Omarchy with the Quickshell bar.
- Disk temperature: at least one disk exposing a hwmon `temp*_input` sensor.

## Install

```bash
omarchy plugin add /home/orr/.config/omarchy/plugins/io.github.orrstudio.hairline-disk --enable
```

Or install it from the plugin marketplace. To place it somewhere specific on the bar:

```bash
omarchy bar move io.github.orrstudio.hairline-disk --section right --index 0
```

## Settings

Set these in Omarchy's bar settings, or on the widget's entry in `~/.config/omarchy/shell.json`:

| Key        | Default | Description |
|------------|---------|-------------|
| `interval` | `2000`  | Refresh interval in milliseconds (500 to 10000). |
| `warnTemp` | `50`    | Warning temperature in °C (accent colour). |
| `critTemp` | `70`    | Critical temperature in °C (urgent colour). |

Changes to settings apply after `omarchy restart shell`.

## Remove

```bash
omarchy plugin remove io.github.orrstudio.hairline-disk
omarchy restart shell
```

The plugin writes no files and changes no configuration other than its own bar entry.

## License

MIT. See [LICENSE](LICENSE).
