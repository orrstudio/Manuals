---
name: omarchy-powermate
description: Griffin PowerMate на Arch/Omarchy (Wayland + PipeWire): установка, systemd-сервис, udev-правило, диагностика и исправленные краши.
---

# omarchy-powermate

Исходники и конфиг: `~/GitHub/Manuals/05 BackUPs/powermate-linux/` (`main.c`, `Makefile`, `powermate.toml`, `tomlc99/`).
Бинарник: `~/.local/bin/powermate`; конфиг: `~/.config/powermate.toml`.

## Что установлено

- udev-правило `/etc/udev/rules.d/60-powermate.rules`:

```
ACTION=="add", SUBSYSTEM=="input", ATTRS{idVendor}=="077d", ATTRS{idProduct}=="0410", SYMLINK+="input/powermate", TAG+="uaccess"
```

Оно само создаёт `/dev/input/powermate -> eventXX` при подключении (проверено 2026-12-30). Отдельный `powermate-symlink.service` не нужен и удалён — его цикл `ln -sf` создавал битый симлинк при отсутствии устройства.

- systemd user-сервис `~/.config/systemd/user/powermate.service`:

```ini
[Unit]
Description=Griffin PowerMate daemon
After=graphical-session.target pipewire.service

[Service]
Type=simple
ExecStart=/home/orr/.local/bin/powermate
Restart=on-failure
RestartSec=5

[Install]
WantedBy=default.target
```

- Группа пользователя: `input` (`id | grep input`).

## Сборка и установка

```bash
cd ~/GitHub/Manuals/05\ BackUPs/powermate-linux
make powermate
systemctl --user stop powermate.service
cp powermate ~/.local/bin/powermate
systemctl --user start powermate.service
```

`cp` поверх работающего бинарника даёт «Текстовый файл занят» — сначала остановить сервис.

Нужны `base-devel`, `libpulse`, `pkgconf`.

## Поведение по умолчанию

Вращение — громкость (шаг `p = 2.0`), нажатие — mute, удержание 1 с — переключатель LED. Кастомные команды — в `powermate.toml`.

## Исправленные баги (2026-12-30)

1. **SIGSEGV при появлении устройства** (`pa_server_info_callback`, `mov 0x30(%rsi)`): libpulse вызывает колбэк с `info == NULL` при ошибке (перезапуск/недоступность PulseAudio), код разыменовывал указатель. Добавлены проверки `info == NULL` / `default_sink_name == NULL` в `pa_server_info_callback` и `info == NULL` в `pa_sink_info_callback`.
2. **Зависание демона без устройства**: `poll_func` блокировался в `while (devfd < 0) { open(); sleep(1); }` и не обрабатывал PulseAudio, из-за чего копились события. Теперь открытие неблокирующее (retry по таймауту 1 с), `set_led`/`update_led` не пишут при `devfd < 0`, при исчезновении устройства fd закрывается.

## Проверка

```bash
systemctl --user status powermate.service --no-pager
ls -l /dev/input/powermate
ls -l /proc/$(pgrep -x powermate)/fd | grep event
journalctl --user -u powermate.service -n 20 --no-pager
```

Устройство должно открыться как `/dev/input/eventNN`; при повороте меняется громкость.
