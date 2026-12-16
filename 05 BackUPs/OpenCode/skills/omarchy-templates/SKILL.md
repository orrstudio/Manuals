# omarchy-templates

Восстановление шаблонов Omarchy из бэкапа.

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


