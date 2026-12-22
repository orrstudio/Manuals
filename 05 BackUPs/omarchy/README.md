# Резервные копии конфигурации Omarchy/Hyprland

Дата резервной копии: 2026-12-21

## Файлы

| Файл | Описание |
|------|----------|
| `hyprland.lua` | Правила окон: привязка к мониторам, рабочие столам, плавающие окна (Адан, Калькулятор), хук maximized для баров |
| `looknfeel.lua` | Раскладка окон по умолчанию: `scrolling` |
| `autostart.lua` | Автозапуск: OrrClock и `swww-start.sh` |
| `swww-start.sh` | Разные обои на каждый монитор через `awww` (замена `swww` с 21.12.2026) |
| `monitors.lua`, `bindings.lua`, `envs.lua`, `input.lua`, `hyprsunset.conf`, `xdph.conf` | Остальные конфиги Hyprland |

## Как восстановить после `omarchy refresh hyprland`

```bash
# 1. Скопируйте резервные копии обратно
cp ~/GitHub/Manuals/05\ BackUPs/omarchy/hyprland.lua ~/.config/hypr/hyprland.lua
cp ~/GitHub/Manuals/05\ BackUPs/omarchy/looknfeel.lua ~/.config/hypr/looknfeel.lua
cp ~/GitHub/Manuals/05\ BackUPs/omarchy/autostart.lua ~/.config/hypr/autostart.lua
cp ~/GitHub/Manuals/05\ BackUPs/omarchy/swww-start.sh ~/.config/hypr/swww-start.sh
cp ~/GitHub/Manuals/05\ BackUPs/omarchy/monitors.lua ~/.config/hypr/monitors.lua
cp ~/GitHub/Manuals/05\ BackUPs/omarchy/bindings.lua ~/.config/hypr/bindings.lua
cp ~/GitHub/Manuals/05\ BackUPs/omarchy/envs.lua ~/.config/hypr/envs.lua
cp ~/GitHub/Manuals/05\ BackUPs/omarchy/input.lua ~/.config/hypr/input.lua

# 2. Примените изменения
hyprctl reload
hyprctl configerrors
```

## Что было изменено

1. **`hyprland.lua`** — правила окон:
   - Все приложения привязаны к своим мониторам и рабочим столам
   - Адан — плавающий, правый край ноутбука
   - Калькулятор — плавающий, левый край ноутбука
   - Хук `hl.on("window.open")` с `maximized` — окна на мониторах 0 и 2 открываются на весь экран без скрытия бара
   - Исправлен класс LocalSend на `org.localsend.localsend_app`

2. **`looknfeel.lua`** — раскладка по умолчанию изменена с `dwindle` на `scrolling`

## Важно

После `omarchy refresh hyprland` все изменения в `~/.config/hypr/` будут сброшены к значениям по умолчанию. Эта резервная копия позволит быстро вернуть вашу конфигурацию.