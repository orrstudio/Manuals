# omarchy-templates-powermate

Восстановление шаблонов Omarchy из бэкапа и установка драйвера Griffin PowerMate на Arch Linux (Wayland + PipeWire).

## 1. Шаблоны Omarchy (~/Templates / ~/.templates)

###_SRC (бэкап со старого компьютера):_
```
/home/orr/GitHub/Manuals/05 BackUps/omarchy/Templates/
```
Содержит: `File`, `File.md`, `File.sh`, `File.txt`, `OfficeExcel.ods`, `OfficeWord.odt`.

### Назначение
Эти файлы попадают в контекстное меню файловых менеджеров (Наутилус и др.) в пункте «Создать новый документ». Окружение находится их через `XDG_TEMPLATES_DIR`.

### Шаги

1. Создать папку шаблонов (скрытую, с точкой):
   ```bash
   mkdir -p ~/.templates
   ```

2. Скопировать все файлы из бэкапа:
   ```bash
   cp -rv "/home/orr/GitHub/Manuals/05 BackUps/omarchy/Templates/." ~/.templates/
   ```

3. Прописать путь в XDG-конфиге:
   ```bash
   # в ~/.config/user-dirs.dirs
   XDG_TEMPLATES_DIR="$HOME/.templates"
   ```

4. Применить:
   ```bash
   xdg-user-dirs-update
   ```

5. Проверить:
   ```bash
   xdg-user-dir TEMPLATES
   # должно вывести: /home/orr/.templates
   ```

6. Если Наутилус не видит шаблоны — перезапустить его:
   ```bash
   nautilus -q && nautilus &
   ```

> Важно: папка должна называться именно `.templates` (скрытая, с точкой), а не `Templates`.

## 2. Установка Griffin PowerMate на Arch Linux

###_SRC:_
```
/home/orr/GitHub/Manuals/05 BackUps/ai/powermate-linux/
```
Файлы: `main.c`, `Makefile`, `60-powermate.rules`, `powermate.toml`, подмодуль `tomlc99/`.

### Предварительные условия
- ОС: Arch Linux (не Ubuntu!)
- Окружение: Wayland, PipeWire (заменяет PulseAudio, предоставляет PulseAudio-совместимый интерфейс)
- Устройство: Griffin PowerMate (USB-версия)

### Установка зависимостей

```bash
pkexec pacman -S --needed base-devel libpulse libnotify pkgconf
```

На Arch нужен `libpulse` (или `pipewire-pulse`), а не пульсовские пакеты из Ubuntu-инструкции.

### Udev-правило

Скопировать правило для создания symlink `/dev/input/powermate`:

```bash
pkexec cp "/home/orr/GitHub/Manuals/05 BackUps/ai/powermate-linux/60-powermate.rules" /etc/udev/rules.d/60-powermate.rules
```

Содержимое правила (улучшенное, с явным SUBSYSTEM и KERNEL):

```
ACTION=="add", SUBSYSTEM=="input", KERNEL=="event*", ENV{ID_USB_DRIVER}=="powermate", SYMLINK+="input/powermate", TAG+="uaccess"
```

Применить правила:

```bash
udevadm control --reload-rules
udevadm trigger
```

> Если `udevadm` не может подключиться к varlink (Wayland-ограничение), правило вступит при следующем подключении устройства или перезагрузке.

### Компиляция

Подмодуль `tomlc99` уже лежит в папке, клонировать отдельно не нужно.

```bash
cd "/home/orr/GitHub/Manuals/05 BackUps/ai/powermate-linux"
make powermate
```

### Настройка прав доступа

1. Добавить пользователя в группу `input` (чтобы можно было читать `/dev/input/event*`):
   ```bash
   pkexec usermod -aG input orr
   ```
   (в текущей сессии группа станет активна после перелогина; для запуска без перелогина используйте `pkexec chmod a+rw /dev/input/event18` временно)

2. Если symlink `/dev/input/powermate` не создался автоматически, создать вручную (от root):
   ```bash
   pkexec ln -sf /dev/input/event18 /dev/input/powermate
   ```

### Установка бинарника и конфига

```bash
mkdir -p ~/.local/bin ~/.config
cp "/home/orr/GitHub/Manuals/05 BackUps/ai/powermate-linux/powermate" ~/.local/bin/powermate
cp "/home/orr/GitHub/Manuals/05 BackUps/ai/powermate-linux/powermate.toml" ~/.config/powermate.toml
```

### Автозапуск через systemd (user service)

Создать файл:
```
/home/orr/.config/systemd/user/powermate.service
```

Содержимое:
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

Применить:

```bash
systemctl --user daemon-reload
systemctl --user enable powermate.service
systemctl --user start powermate.service
```

Проверить статус:

```bash
systemctl --user status powermate.service
```

### Проверка работы

1. Подключить Griffin PowerMate к USB.
2. Ядро должно определить устройство: `lsusb` или `dmesg | grep -i powermate`.
3. Input-устройство появится как `/dev/input/eventXX` (например, `event18`).
4. Udev создаст symlink `/dev/input/powermate -> /dev/input/eventXX`.
5. Демон `powermate` откроет устройство и начнёт обрабатывать вращение ручки (громкость) и нажатие (мут/светодиод).
6. Если устройство не открывается — отключить и снова подключить к USB, или перезагрузить компьютер.

### Конфигурация

По умолчанию:
- Вращение knob'а — меняет громкость.
- Нажатие на knob — mute.
- Удержание knob'а 1 секунду — переключает светодиод.

Конфиг: `~/.config/powermate.toml` (или `/etc/powermate.toml`). Если не найден — используются настройки по умолчанию.

### Возможные проблемы

| Проблема | Решение |
|---|---|
| `Could not open /dev/input/powermate: No such file or directory` | Устройство не подключено или symlink не создан. Подключите USB или создайте symlink вручную. |
| `Permission denied` | Пользователь не в группе `input` или нет прав на `/dev/input/event*`. Выполните `pkexec usermod -aG input orr` и перелогиньтесь, либо `pkexec chmod a+rw /dev/input/eventXX`. |
| `udevadm: Failed to connect to udev via varlink` | Ограничение Wayland. Правило применится после перезагрузки или повторного подключения устройства. |
| Powermate не запускается после перезагрузки | Убедитесь, что `systemctl --user enable powermate.service` выполнен и сервис в `default.target`. |
