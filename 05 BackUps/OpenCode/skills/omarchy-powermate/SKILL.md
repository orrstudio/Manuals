# omarchy-powermate

Установка драйвера Griffin PowerMate на Arch Linux (Wayland + PipeWire).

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
| Powermate падает с SIGSEGV при подключении устройства | Баг в бинарнике `powermate` (stripped, нет символов): NULL deref по смещению `0x30` в коде `powermate+0x31e4`, вызываемом из PulseAudio main loop (`pa_mainloop_iterate`). Два экземпляра демона падают одновременно при появлении `/dev/input/powermate`. Не баг Omarchy. |

---

## 3. Диагностика краша powermate (SIGSEGV)

**Событие:** Tue 2026-12-08 11:51:23 +04, PID 2348 (и PID 1316 в ту же секунду), binary `/home/orr/.local/bin/powermate`.

**Механизм (доказано):**
- `coredumpctl info 2348`: `Signal: 11 (SEGV)`, `si_code: SEGV_MAPERR`, `Command Line: powermate -d`
- Kernel log: `segfault at 30 ip ...48 8b 76 30...` — инструкция `mov rsi,[rsi+0x30]`, `error 4` (чтение, страница не presenti)
- Crash-кадр: `powermate+0x31e4` (собственный код binary, stripped — символов нет)
- Стек вызова: `pa_mainloop_iterate → pa_mainloop_dispatch → libpulsecommon → libpulse → powermate+0x31e4`

**Триггер (из журнала):**
- `11:51:22` — `powermate[1316]`: `Attempting to open /dev/input/powermate` → `Error: No such file or directory`
- В ту же секунду `pkexec` выполнил `ln -sf /dev/input/event18 /dev/input/powermate`
- `11:51:23` — оба экземпляра (PID 1316 и 2348) падают по одной и той же инструкции в одном смещении бинарника

**Вывод:** powermate не обрабатывает появление/изменение устройства `/dev/input/powermate` на лету — при появлении симлинка строит объект устройства с нулевым указателем и падает при доступе к полю по смещению `0x30`. Это баг самого powermate, не Omarchy. Жаловаться в Omarchy не стоит.

**Данные:** пользовательских данных не потеряно, `powermate.service` перезапускается systemd selbst.

---

## 4. Надёжный `/dev/input/powermate` после перезагрузки

**Проблема:** udev-правило с `ENV{ID_USB_DRIVER}=="powermate"` не срабатывает при загрузке — переменная проставляется ядром **после** того, как udev уже обработал событие `add` устройства. Симлинк `/dev/input/powermate` не создаётся, демон в цикле `Error: No such file or directory`.

**Номера `eventXX` нестабильны** между перезагрузками (event17, event18 и т.д.), поэтому жёсткий symlink на `/dev/input/event18` не надёжен.

**Решение (работает):**

1. Системный сервис `/etc/systemd/system/powermate-symlink.service` (`Type=simple`, `Restart=always`) — в цикле каждые 5 секунд проверяет и восстанавливает симлинк из стабильного пути `by-id`:

   ```ini
   [Unit]
   Description=Persistent /dev/input/powermate symlink
   After=systemd-udev-settle.service

   [Service]
   Type=simple
   ExecStart=/bin/sh -c 'while true; do [ -e /dev/input/powermate ] || ln -sf /dev/input/by-id/usb-Griffin_Technology__Inc._Griffin_PowerMate-event-if00 /dev/input/powermate; sleep 5; done'
   Restart=always
   RestartSec=5

   [Install]
   WantedBy=default.target
   ```

   ```bash
   pkexec systemctl enable powermate-symlink.service
   pkexec systemctl start powermate-symlink.service
   ```

2. Пользовательский сервис `~/.config/systemd/user/powermate.service` — без `ExecStartPre` (он не нужен, т.к. symlink держит системный сервис):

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

   ```bash
   systemctl --user daemon-reload
   systemctl --user enable powermate.service
   systemctl --user start powermate.service
   ```

3. Не использовать `/etc/modules-load.d/powermate.conf` — не решает проблему порядка загрузки udev vs модуля ядра.

**Проверено:** после применения `powermate.service` — `active (running)`, `/dev/input/powermate` существует, ошибок `No such file or directory` нет. Необходимо подтвердить после следующей перезагрузки.
