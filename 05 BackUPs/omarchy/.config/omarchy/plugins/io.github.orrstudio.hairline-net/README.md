# Hairline Network

A quiet network download/upload speed readout for the Omarchy bar.

```
↓12.5K ↑3.4M
```

- **Speed** for download and upload in bytes/sec, compact suffixes `b` / `K` / `M` / `G`.
- **Active interface only.** Reads `rx_bytes`/`tx_bytes` from the interface on the default route (`ip route get`), not summed across all interfaces.
- **Follows your theme.** Every colour and the font come from the live Omarchy theme, so `omarchy theme set` restyles it with the rest of the bar.
- **Compact width.** No extra padding — the widget takes only the space its text needs, so the bar never shifts as numbers change.
- **Read-only.** No popup, no click actions.

## Light on resources

- Network speeds are read from `/sys/class/net/<active>/statistics` every `interval` ms via a short shell probe.

## Requirements

- Omarchy with the Quickshell bar.

## Install

```bash
omarchy plugin add /home/orr/.config/omarchy/plugins/io.github.orrstudio.hairline-net --enable
```

Or install it from the plugin marketplace. To place it somewhere specific on the bar:

```bash
omarchy bar move io.github.orrstudio.hairline-net --section right --index 0
```

## Settings

Set these in Omarchy's bar settings, or on the widget's entry in `~/.config/omarchy/shell.json`:

| Key        | Default | Description |
|------------|---------|-------------|
| `interval` | `2000`  | Refresh interval in milliseconds (500 to 10000). |

Changes to settings apply after `omarchy restart shell`.

## Remove

```bash
omarchy plugin remove io.github.orrstudio.hairline-net
omarchy restart shell
```

The plugin writes no files and changes no configuration other than its own bar entry.

## License

MIT. See [LICENSE](LICENSE).
