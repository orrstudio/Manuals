# Резервные копии конфигурации Omarchy/Hyprland

Дата резервной копии: $(date +%Y-%m-%d)

## Файлы

| Файл | Описание |
|------|----------|
| `hyprland.lua` | Правила окон: привязка к мониторам, рабочие столам, плавающие окна (Адан, Калькулятор), хук maximized для баров |
| `looknfeel.lua` | Раскладка окон по умолчанию: `scrolling` |

## Как восстановить после `omarchy refresh hyprland`

```bash
# 1. Скопируйте резервные копии обратно
cp ~/Документы/omarchy-backup/$(date +%Y-%m-%d)/hyprland.lua ~/.config/hypr/hyprland.lua
cp ~/Документы/omarchy-backup/$(date +%Y-%m-%d)/looknfeel.lua ~/.config/hypr/looknfeel.lua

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