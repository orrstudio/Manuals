# Hairline GPU

A quiet GPU load and temperature readout for the Omarchy bar.

```
[GPU.png] 0%  34°
```

- **Load** for GPU, underlined by a hairline gauge coloured by threshold (muted → accent → urgent).
- **Temperature** for GPU coloured by the same thresholds.
- **Follows your theme.** Every colour and the font come from the live Omarchy theme, so `omarchy theme set` restyles it with the rest of the bar.
- **Compact width.** No extra padding — the widget takes only the space its text needs.
- **Read-only.** No popup, no click actions.

## Light on resources

- AMD GPUs are read from sysfs (`gpu_busy_percent` and the amdgpu hwmon sensor), without processes.
- NVIDIA GPUs use one long-lived `nvidia-smi` that reports once per interval, instead of starting a new process each tick.
- Intel GPUs are not supported; the GPU reading is hidden when no supported GPU is found.

## Requirements

- Omarchy with the Quickshell bar.
- GPU (optional): `nvidia-smi` from the NVIDIA driver, or an AMD GPU using `amdgpu`.

## Install

```bash
omarchy plugin add /home/orr/.config/omarchy/plugins/io.github.orrstudio.hairline-gpu --enable
```

Or install it from the plugin marketplace. To place it somewhere specific on the bar:

```bash
omarchy bar move io.github.orrstudio.hairline-gpu --section right --index 0
```

## Settings

Set these in Omarchy's bar settings, or on the widget's entry in `~/.config/omarchy/shell.json`:

| Key        | Default | Description |
|------------|---------|-------------|
| `interval` | `2000`  | Refresh interval in milliseconds (500 to 10000). |
| `gpu`      | `nvidia` | `auto`, `nvidia`, `amd` or `off`. |
| `warnGpu`  | `70`    | GPU warning threshold in percent (accent colour). |
| `critGpu`  | `90`    | GPU critical threshold in percent (urgent colour). |

`auto` uses `nvidia-smi` when it is installed, otherwise an AMD GPU. On machines with a battery, `auto` turns the GPU reading off. Polling a hybrid laptop's discrete GPU stops it from sleeping and drains the battery. Set `gpu` to `nvidia` or `amd` to show it anyway.

Changes to settings apply after `omarchy restart shell`.

## Remove

```bash
omarchy plugin remove io.github.orrstudio.hairline-gpu
omarchy restart shell
```

The plugin writes no files and changes no configuration other than its own bar entry.

## License

MIT. See [LICENSE](LICENSE).
