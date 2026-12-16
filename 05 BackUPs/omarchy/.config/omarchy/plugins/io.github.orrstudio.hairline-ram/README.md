# Hairline RAM

A quiet memory and swap load readout for the Omarchy bar.

```
[RAM.png]55% 12%
```

- **Load** for RAM and Swap, read from `/proc/meminfo`. First number is RAM, second is Swap.
- **Hairline gauge** underneath each percentage, coloured by the same threshold (muted → accent → urgent).
- **Colours by threshold.** Each percentage is muted below warning, accent at warning, urgent at critical.
- **Follows your theme.** Every colour and the font come from the live Omarchy theme, so `omarchy theme set` restyles it with the rest of the bar.
- **Compact width.** No extra padding — the widget takes only the space its text needs.
- **Read-only.** No popup, no click actions.

## Light on resources

- Memory and swap load are plain file reads from `/proc/meminfo`.

## Requirements

- Omarchy with the Quickshell bar.

## Install

```bash
omarchy plugin add /home/orr/.config/omarchy/plugins/io.github.orrstudio.hairline-ram --enable
```

Or install it from the plugin marketplace. To place it somewhere specific on the bar:

```bash
omarchy bar move io.github.orrstudio.hairline-ram --section right --index 0
```

## Settings

Set these in Omarchy's bar settings, or on the widget's entry in `~/.config/omarchy/shell.json`:

| Key        | Default | Description |
|------------|---------|-------------|
| `interval` | `2000`  | Refresh interval in milliseconds (500 to 10000). |
| `warnMem`  | `70`    | RAM warning threshold in percent (accent colour). |
| `critMem`  | `90`    | RAM critical threshold in percent (urgent colour). |
| `warnSwap` | `70`    | Swap warning threshold in percent (accent colour). |
| `critSwap` | `90`    | Swap critical threshold in percent (urgent colour). |

Changes to settings apply after `omarchy restart shell`.

## Remove

```bash
omarchy plugin remove io.github.orrstudio.hairline-ram
omarchy restart shell
```

The plugin writes no files and changes no configuration other than its own bar entry.

## License

MIT. See [LICENSE](LICENSE).
