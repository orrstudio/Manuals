---
name: omarchy-templates
description: Восстановление шаблонов документов Omarchy (~/.templates) из бэкапа для контекстного меню файловых менеджеров.
---

# omarchy-templates

Шаблоны для пункта «Создать новый документ» берутся из `XDG_TEMPLATES_DIR` (`~/.templates`, папка с точкой, не `Templates`). Бэкап:

```
~/GitHub/Manuals/05 BackUPs/omarchy/Templates/
```

Восстановление:

```bash
mkdir -p ~/.templates
cp -a ~/GitHub/Manuals/05\ BackUPs/omarchy/Templates/. ~/.templates/
grep -q '^XDG_TEMPLATES_DIR' ~/.config/user-dirs.dirs || \
  echo 'XDG_TEMPLATES_DIR="$HOME/.templates"' >> ~/.config/user-dirs.dirs
xdg-user-dirs-update
xdg-user-dir TEMPLATES   # должно быть /home/orr/.templates
```

Если Nautilus не видит шаблоны — перезапустить его: `nautilus -q && nautilus &`.
