# Hairline CPU

A quiet CPU load and temperature readout for the Omarchy bar.

```
[CPU.png] 3%  49°
```

- **Load** for CPU, underlined by a hairline gauge coloured by threshold (muted → accent → urgent).
- **Temperature** for CPU coloured by the same thresholds.
- **Follows your theme.** Every colour and the font come from the live Omarchy theme, so `omarchy theme set` restyles it with the rest of the bar.
- **Compact width.** No extra padding — the widget takes only the space its text needs.
- **Read-only.** No popup, no click actions.

## Light on resources

- CPU load is read from `/proc/stat`, CPU temperature from the CPU's hwmon sensor.

## Requirements

- Omarchy with the Quickshell bar.
- CPU temperature: an AMD (`k10temp` or `zenpower`) or Intel (`coretemp`) sensor.

## Install

```bash
omarchy plugin add /home/orr/.config/omarchy/plugins/io.github.orrstudio.hairline-cpu --enable
```

Or install it from the plugin marketplace. To place it somewhere specific on the bar:

```bash
omarchy bar move io.github.orrstudio.hairline-cpu --section right --index 0
```

## Settings

Set these in Omarchy's bar settings, or on the widget's entry in `~/.config/omarchy/shell.json`:

| Key        | Default | Description |
|------------|---------|-------------|
| `interval` | `2000`  | Refresh interval in milliseconds (500 to 10000). |
| `warnCpu`  | `70`    | CPU warning threshold in percent (accent colour). |
| `critCpu`  | `90`    | CPU critical threshold in percent (urgent colour). |

Changes to settings apply after `omarchy restart shell`.

## Remove

```bash
omarchy plugin remove io.github.orrstudio.hairline-cpu
omarchy restart shell
```

The plugin writes no files and changes no configuration other than its own bar entry.

## License

MIT. See [LICENSE](LICENSE).
