<a id="menu"></a>

<img src="https://github.com/user-attachments/assets/99fb4512-b584-470d-ac4f-e7fdb0863766" height="300" align="middle">

- ### [ 🖥️ СИСТЕМНЫЕ ПРИЛОЖЕНИЯ](#system-apps)
  - #### [ 🔌 Boot](#boot)
  - #### [ 🌐 Network](#network)
  - #### [ 🛠️ System Tools](#system-tools)
  - #### [ 🖥️ Remote Desktop Apps](#remote-desktop-apps)
  - #### [ 📁 Commanders](#commanders)
  - #### [ 💻 Terminal](#terminal)
  - #### [ 🌍 Internet](#internet)
  - #### [ 🔒 Security](#security)
  - #### [ ⚙️ Settings Applications for GNOME](#settings-applications-for-gnome)
  - #### [ 🧩 Extensions for GNOME](#extensions-for-gnome)
- ### [ 📄 OFFICE](#office-softs)
- ### [ 📚 E-BOOKS](#e-books)
- ### [ 🎵 AUDIO & VIDEO](#audio--video)
- ### [ 📷 PHOTO](#photo)
- ### [ 💻 DEVELOPE](#develope)
- ### [ 🎮 GAMES](#games)

<a id="system-apps"></a>
# 🖥️ СИСТЕМНЫЕ ПРИЛОЖЕНИЯ [↑](#menu)

## 🔌 Boot [↑](#menu)

> Чтобы отображать лог загрузки Линукса, нужно раскомментировать в файле `/etc/systemd/system.conf` строку с надписью `ShowStatus=yes`

- [Ventoy](https://github.com/ventoy/Ventoy "A new bootable USB solution.")
- [ЗАГРУЗОЧНЫ ДИСК SUPER GRUB2 2.04S1](https://www.supergrubdisk.org/category/download/supergrub2diskdownload/super-grub2-disk-stable/ "Это iso загрузочного диска для испорченных загрузок установленных систем линукс")
- [Boost Changer](https://github.com/nbebaw/boostchanger "Управляет турбонаддувом процессора и настройками скорости процессора")

## 🌐 Network [↑](#menu)

- [Sniffnet](https://sniffnet.net/) - Отслеживать свой интернет-трафик.
- [What IP](https://flathub.org/ru/apps/org.gabmus.whatip "Информация о вашем IP")
- telnet (pacman -S inetutils)
- nman - программа для определения открытых портов сервера
- networkmanager-openvpn - [tutorial](https://www.youtube.com/watch?v=2oCpjla-lw0)
- samba, smbclient, cifs-utils, gvfs-smb — [MANUAL для настройки сети SAMBA](https://github.com/orrstudio/My-Notes-and-Manuals/blob/main/03%20HELP%20%26%20MAN/11%20SAMBA%20(%D0%9D%D0%90%D0%A1%D0%A2%D0%A0%D0%9E%D0%99%D0%9A%D0%98).md)
- FileZilla (FTP)
- [FreeFileSync](https://freefilesync.org "Программа сравнивает содержимое двух директорий, определяет какие файлы были изменены и выполняет синхронизацию только измененных файлов, сводя к минимуму копирование данных. Может использоваться для создания резервных копий данных. Работает с FTP и SFTP")
- TOR PROXY - Включаем [TOR](https://wiki.archlinux.org/title/tor) в терминале под рутом и настраиваем [GNOME Proxy Switcher](https://extensions.gnome.org/extension/771/proxy-switcher/) как показано в [видео](https://www.youtube.com/watch?v=mM9680l7MyY&list=PLcrZh07ZsO5GO97bZtxqFlSw26UKgz5lB&index=10).
- [IP Lookup](https://flathub.org/ru/apps/io.github.bytezz.IPLookup) - Найти информацию об IP-адресе интернет-провайдерa, географическое положение IP-адреса и т.д.

## 🛠️ System Tools [↑](#menu)

- HydraPaper - Для обоев на два монитора раздельно.
- qt5ct, qt6ct, kvantum (Для настройки темного режима Qt приложений)
- [Distrobox](https://github.com/89luca89/distrobox) - Используйте любой дистрибутив Linux внутри своего терминала
- [Flatseal](https://flathub.org/ru/apps/com.github.tchx84.Flatseal "Это графическая утилита для просмотра и изменения разрешений ваших приложений Flatpak.") - Утилита управления разрешениями Flatpak
- [Warehouse](https://flathub.org/ru/apps/io.github.flattool.Warehouse "управляет установленными пакетами Flatpak, их пользовательскими данными и репозиториями.") - Утилита управления установленными пакетами Flatpak
- [Gear Lever](https://flathub.org/ru/apps/it.mijorus.gearlever "Утилита управления AppImages! Gear Lever создаёт ярлыки приложений, обновляет и хранить несколько версий одновременно") - Утилита управления AppImages
- [Iconic](https://flathub.org/ru/apps/nl.emphisia.icon) - добавить значок папке
- [PulseAudio Volume Control](https://flathub.org/ru/apps/org.pulseaudio.pavucontrol "Это инструмент управления громкостью («микшер») для звукового сервера PulseAudio. Позволяет управлять громкостью каждого потока воспроизведения в отдельности.") - pavucontrol это микшер звука PulseAudio сервера
- [Easy Effects](https://github.com/wwmm/easyeffects?tab=readme-ov-file) - инструмент для манипуляций со звуком
- [pwvucontrol](https://flathub.org/ru/apps/com.saivert.pwvucontrol) - инструмент для манипуляций со звуком
- [File manager functionality](https://wiki.archlinux.org/title/File_manager_functionality_(%D0%A0%D1%83%D1%81%D1%81%D0%BA%D0%B8%D0%B9) "Монтирование цифровых фотоаппаратов и мобильных устройств и многое другое")
- dconf-editor - все настройки gnome в одном месте
- hardinfo - Информация о системе и устройствах
- File Roller — Archive Manager
- timeshift
- [Mission Center](https://flathub.org/ru/apps/io.missioncenter.MissionCenter)
- Stacer — Утилита для мониторинга, оптимизации, настройки и очистки системы.
- [Шрифты](https://github.com/orrstudio/Manuals/blob/main/03%20HELP%20%26%20MAN/07%20%D0%A3%D1%81%D1%82%D0%B0%D0%BD%D0%BE%D0%B2%D0%BA%D0%B0%20%D0%A8%D1%80%D0%B8%D1%84%D1%82%D0%BE%D0%B2.md)
- [gerb](https://github.com/epilys/gerb) - font editor
- [PAMAC](https://gitlab.manjaro.org/applications/pamac) - Графический менеджер пакетов для Arch Linux с поддержкой Alpm, AUR, Appstream, Flatpak и Snap
- [YAY](https://github.com/orrstudio/Manuals/blob/main/03%20HELP%20%26%20MAN/01%20Yay%20%E2%80%93%20%D0%95%D1%89%D0%B5%20%D0%BE%D0%B4%D0%B8%D0%BD%20%D0%BD%D0%B0%D0%B4%D0%B5%D0%B6%D0%BD%D1%8B%D0%B9%20%D0%BF%D0%BE%D0%BC%D0%BE%D1%89%D0%BD%D0%B8%D0%BA%20AUR%2C%20%D0%BD%D0%B0%D0%BF%D0%B8%D1%81%D0%B0%D0%BD%D0%BD%D1%8B%D0%B9%20%D0%BD%D0%B0%20GO%20%E2%80%93%20IT%20is%20good.md) - менеджер пакетов для Arch Linux
- [DOSBox](https://www.dosbox.com/)
- [NTFS-3G](https://wiki.archlinux.org/title/NTFS-3G_%28%D0%A0%D1%83%D1%81%D1%81%D0%BA%D0%B8%D0%B9%29 "Поддержка NTFS томов")
- [QEMU](https://www.qemu.org/) - Эмулятор и виртуализатор аппаратного обеспечения
  > Команда установки: `yay -Sy libvirt virt-manager qemu extra/qemu-arch-extra extra/qemu-guest-agent dnsmasq edk2-ovmf iptables ebtables dmidecode`
  > [Install tutorial -1](https://www.youtube.com/watch?v=Izxng1e67KE&list=PL6gG7zVB_EJxCYuQAKMwWXZqxED7FAesN&index=4)
  > [Install tutorial -2](https://www.youtube.com/watch?v=h4M36yHjnLM&list=PLjW32vCGNUuY7fcnkEjeHZPtr3Gibswb9&index=14)
- [Oracle VM VirtualBox](https://www.virtualbox.org/ "Мощный продукт виртуализации x86 и AMD64/Intel64 для корпоративного и домашнего использования.")
- [Brasero](https://pingvinus.ru/program/brasero "Brasero — программа для записи дисков в Linux. Обладает всеми необходимыми функциями для записи и копирования дисков. Программа Brasero может записывать обычные CD/DVD диски с данными, звуковые диски, видеопроекты, образы дисков (iso и cue), копировать и форматировать диски.")
- [Actiona](https://github.com/Jmgr/actiona "Макросы для Linux. Actiona - это инструмент автоматизации, который позволяет вам выполнять множество действий на вашем компьютере, таких как эмуляция щелчков мыши, нажатия клавиш, отображения окон сообщений, редактирования текстовых файлов и т. Д. Задачи можно создавать с помощью простого редактора или с помощью программирования EcmaScript (JavaScript). язык для дополнительной настройки. Actiona является кроссплатформенной.")
- [PDF4QT](https://flathub.org/ru/apps/io.github.JakubMelka.Pdf4qt "для просмотра/редактирования PDF-файлов")
- [Adobe Reader](https://flathub.org/ru/apps/com.adobe.Reader "официальное программное обеспечение Adobe для просмотра, печати и аннотирования PDF-документов.")
- [PowerMate](https://github.com/stefansundin/powermate-linux "Linux userspace driver for the Griffin PowerMate. (For the classic USB model. There is a proof-of-concept for the Bluetooth model.)")
- [CPU-X](https://flathub.org/ru/apps/io.github.thetumultuousunicornofdarkness.cpu-x "Собирает информацию о процессоре, материнской плате и многом другом.")
- [Shortcut](https://flathub.org/ru/apps/io.github.andreibachim.shortcut "Сделайте ярлыки приложений")
- [PeaZip](https://peazip.github.io/peazip-linux.html "МЕНЕДЖЕР АРХИВОВ ДЛЯ LINUX")

## 🖥️ Remote Desktop Apps [↑](#menu)

- [RustDesk](https://github.com/rustdesk/rustdesk "Приложение для удаленного рабочего стола с открытым исходным кодом на всех устройствах, предназначенное для самостоятельного размещения в качестве альтернативы TeamViewer.")
- [AnyDesk](https://anydesk.com "Решение для удаленного доступа")
- [Tiny RDM](https://github.com/tiny-craft/tiny-rdm "Tiny RDM (Tiny Redis Desktop Manager) — современный, красочный и сверхлегкий клиент Redis с графическим интерфейсом для Mac, Windows и Linux.")

<a id="commanders"></a>
## 📁 Commanders [↑](#menu)

- [Double Commander](https://github.com/doublecmd/doublecmd) - Двухпанельный файловый менеджер
- [Midnight Commander (mc)](https://midnight-commander.org/) - Классический двухпанельный файловый менеджер для терминала
- [ranger](https://ranger.github.io/) - Терминальный файловый менеджер с привязками клавиш в стиле vim

## 💻 Terminal - [7 удивительных инструментов CLI, без которых вы не сможете жить ](https://www.youtube.com/watch?v=mmqDYw9C30I) [↑](#menu)


- bash-completion
- [FZF (Командная строка Fuzzy Finder) ](https://github.com/junegunn/fzf) - ✨ Современная альтернатива tree и history.
- [eza](https://github.com/eza-community/eza) - ✨ Современная альтернатива ls.
- tree - Дерево файлов и каталогов в терминале
- git - Система контроля версий
- wget - Утилита для скачивания файлов из интернета
- terminator - Много-оконный терминал
- ranger — терминальный файловый менеджер для Linux.
- nano - Консольный Текстовый Редактор
- mc - файловый менеджер для Linux.
- [systemctl-tui](https://github.com/rgwood/systemctl-tui "Быстрый и простой TUI для взаимодействия со службами systemd и их журналами.") - взаимодействия со службами systemd и их журналами
- [INTELLI-SHELL](https://github.com/lasantosr/intelli-shell) - хранилище закладок для команд в терминале
- [Translate Shell](https://www.soimort.org/translate-shell) - Переводчик командной строки
- [sshuttle](https://github.com/sshuttle/sshuttle) - VPN через SSH или Прокси-сервер, который работает как VPN форвард по ssh. Не требует админ. Поддерживает туннелирование DNS.
  > Ставим `sshuttle` на клиенте и запускаем там же в терминале: `sshuttle -vvvv -r ubuntu@168.188.188.188 -x 168.188.188.188 0/0` для подключения.
  > [VIDEO TUTORIAL](https://www.youtube.com/watch?v=7XDOuH-MPvw)
- [SSHMenu Utility](https://github.com/Orr888/SSHMenu "Сценарий Bash для управления вашими ssh-соединениями, который создает меню (через диалог в терминале) из вашего файла ~/.ssh/config.")
- duf - Показывает информацию про диски в табличной форме (аналог df).
- TMUX
- Recoll — утилита для поиска файлов по содержимому.
- xclip - буфер обмена для командной строки

## 🌍 Internet [↑](#menu)

- Zen
- FireFOX
- Google Chrome
- [CrowTranslate](https://flathub.org/ru/apps/io.crow_translate.CrowTranslate) - Переводчик переводить и озвучивать текст с помощью Google, Yandex, Bing, LibreTranslate и Lingva translate API.
- MEGA
- pCloud
- [uGet Download Manager](https://ugetdm.com/ "Консольный и Графический Менеджер Закачки и Торрента")
- [uGet Integrator](https://github.com/ugetdm/uget-integrator "Интегрируйте uGet Download Manager с Google Chrome, Chromium, Opera, Vivaldi и Mozilla Firefox")
- [Telegram Desktop](https://desktop.telegram.org)
- [XAMPP Apache + MariaDB + PHP + Perl](https://www.apachefriends.org/ru/index.html "Кроссплатформенный веб-сервер: Apache, MariaDB, PHP и Perl в одном пакете для разработки и тестирования веб-приложений")
- [Youtube Downloader Plus](https://flathub.org/ru/apps/io.github.aandrew_me.ytdn "Скачивайте видео и аудио с сотен сайтов")

## 🔒 Security [↑](#menu)

- [Менеджер Паролей - GPG, Pass, QtPass, Kleopatra](https://github.com/orrstudio/Manuals/blob/main/03%20HELP%20%26%20MAN/26%20%D0%9C%D0%B5%D0%BD%D0%B5%D0%B4%D0%B6%D0%B5%D1%80%20%D0%9F%D0%B0%D1%80%D0%BE%D0%BB%D0%B5%D0%B9%20-%20GPG%2C%20Pass%2C%20QtPass%2C%20Kleopatra.md)
- [GUFW](http://gufw.org/ "FireWall для Linux") - После установки включаем в автозапуск `systemctl enable ufw`
- [hBlock](https://github.com/hectorm/hblock "Блокировщик рекламы и вредоносных доменов. Делает записи в /etc/hosts файле.") - После установки hBlock следует запустить в терминале: ($ sudo hblock) Для временного отключения hBlock введите в терминале: ($ sudo hblock -S none -D none)

## 🧩 Extensions for GNOME [↑](#menu)

<img src="https://raw.githubusercontent.com/andyholmes/gnome-shell-extensions-badge/master/get-it-on-ego.svg?sanitize=true" alt="Get it on GNOME Extensions" height="100" align="middle">

- [Just Perfection](https://extensions.gnome.org/extension/3843/just-perfection/ "Tweak Tool to Customize GNOME Shell")
- [Vitals](https://github.com/corecoding/Vitals "Отображение информации в строке состояния GNOME (память, процессор, скорость интернета и т.д.")
- [TopHat](https://extensions.gnome.org/extension/5219/tophat "TopHat отображает активность процессора, памяти, диска и сети в верхней панели GNOME.")
- [GPaste](https://www.imagination-land.org/tags/GPaste.html "Система управления буфером обмена для GNOME 40 - (Clipboard management system)")
- [CliboardIndicator](https://extensions.gnome.org/extension/779/clipboard-indicator/)
- [Net Speed Simpl](https://github.com/prateekmedia/netspeedsimplified "Виджет на температуру, скорость интернета, использование памяти и загрузку процессора.")
- [GSConnect](https://extensions.gnome.org/extension/1319/gsconnect "GSConnect - это полная реализация KDE Connect специально для GNOME Shell с интеграцией Nautilus, Chrome и Firefox. Он не зависит от настольного приложения KDE Connect и не будет работать с установленным приложением. KDEConnect позволяет устройствам безопасно обмениваться контентом, например, уведомлениями или файлами, а также использовать другие функции, такие как SMS-сообщения и удаленное управление. Команда KDE Connect имеет приложения для Linux, BSD, Android, Sailfish, iOS, macOS и Windows.")

<a id="settings-applications-for-gnome"></a>
## ⚙️ Applications for GNOME [↑](#menu)

- gnome-control-center — Центр управления
- gnome-tweaks — Дополнительные настройки
- Adwaita Dark — Темная тема для GNOME (предоставляется пакетом gnome-themes-extra)
- transmission - torrent client
- GtkHash - Hash summ files
- seahorse - Хранитель паролей и создатель ключей SSH, PGP
- gnome-screenshot
- System Monitor (HTOP)
- fonts
- system log
- GCalctool — калькулятор
- Gconf-editor — редактор конфигураций
- Gedit — текстовый редактор
- Таблица символов Юникода
- Tsclient — удаленное администрирование
- EasyTAG — редактор тегов ID3.
- Dia — создание диаграмм
- Conglomerate — Редактор XML
- Guake — выпадающий эмулятор терминала

<a id="office-softs"></a>
# 📄 OFFICE [↑](#menu)

- [Libre Office](https://ru.libreoffice.org "LibreOffice — мощный офисный пакет, полностью совместимый с 32/64-битными системами. Переведён более чем на 30 языков мира. Поддерживает большинство популярных операционных систем, включая GNU/Linux, Microsoft Windows и Mac OS X.")
- [Sigil & PageEdit](https://sigil-ebook.com/ "Sigil - Редактор электронных книг EPUB / PageEdit - это редактор WYSIWYG XHTML, предназначенный как приложение Sigil Companion.")
- [Thorium](https://github.com/edrlab/thorium-reader/releases "Кроссплатформенное desktop-ное приложение для чтения электронных книг EPUB")

<a id="e-books"></a>
# 📚 E-BOOKS [↑](#menu)

- [Calibre](https://calibre-ebook.com/) - Комплексное решение для управления электронными книгами: конвертация, каталогизация, чтение и отправка на устройства
- [FBReader](https://fbreader.org/) - Кроссплатформенный читалка электронных книг с поддержкой множества форматов
- [Okular](https://okular.org/) - Универсальный просмотрщик документов от KDE с поддержкой PDF, EPUB, DjVu и других форматов
- [Thorium Reader](https://github.com/edrlab/thorium-reader) - Доступный читалка EPUB с поддержкой аудиокниг и специальных возможностей

<a id="audio--video"></a>
# 🎵 AUDIO & VIDEO [↑](#menu)

## 🎧 Players [↑](#menu)

- [SMPlayer](https://flathub.org/ru/apps/info.smplayer.SMPlayer "Audio Video Player")
- [Qmmp](https://flathub.org/ru/apps/com.ylsoftware.qmmp.Qmmp "Audio Player")
- [Audacious](https://flathub.org/ru/apps/org.atheme.audacious "Audio Player")
- [Kid3](https://kid3.kde.org "Редактoр тегoв audio файлoв")

## 🎬 Montaj [↑](#menu)

- [SHOTCUT](https://flathub.org/ru/apps/org.shotcut.Shotcut "Видео монтаж")
- [OBS Studio](https://flathub.org/ru/apps/com.obsproject.Studio "Запись Экрана")
- [REAPER](https://www.reaper.fm "Аудио монтаж")
- [ocenaudio](https://www.ocenaudio.com/ "Аудио монтаж")
- [Ardour](https://ardour.org/ "Аудио монтаж")

## 🔄 Converters [↑](#menu)

- [HandBrake](https://flathub.org/ru/apps/fr.handbrake.ghb "Конвертер видео")
- [FF Multi Converter](https://sites.google.com/site/ffmulticonverter/home "Конвертер аудио, видео, изображений и документов между всеми популярными форматами")
- [youtube-dl-gui](https://github.com/jely2002/youtube-dl-gui/releases/tag/v2.2.2 "youtube-dl-gui")
- [VoiceGen](https://flathub.org/ru/apps/io.gitlab.persiangolf.voicegen "преобразовывать текст в речь")
- [Voxtype](https://github.com/atheerium/voxtype "Голосовой ввод текста для Linux. Нажимаете `ScrolLock`, говорите — и ваши слова вставляются в любое активное приложение: терминал, редактор, браузер или чат. Распознавание через модели Whisper Groq / Deepgram / Mistral — со своим бесплатным API-ключом. Работает на X11 и Wayland на Sway, Hyprland, KDE, GNOME, XFCE, i3. Установка: `curl -fsSL https://github.com/atheerium/voxtype/releases/latest/download/install.sh | bash`")

<a id="photo"></a>
# 📷 PHOTO [↑](#menu)

- [Lap](https://github.com/julyx10/lap "Private Local Photo Manager")
- [gThumb](https://pingvinus.ru/program/gthumb "Программа просмотра изображений для рабочего стола GNOME")
- [digiKam](https://www.digikam.org/download) - Управления цифровыми фотографиями. Импорт, управление, редактирование, обмен фотографиями и необработанными файлами.
- [darktable](https://www.darktable.org/ "Приложение для обработки фотографий")
- [Gimp](https://www.gimp.org/ "Программа для создания и обработки растровой графики и частичной поддержкой работы с векторной графикой")
- [Inkscape](https://inkscape.org/)
- [Krita](https://krita.org/en/)
- [MyPaint](https://github.com/mypaint/mypaint/releases/tag/v2.0.1) - программа для рисования
- [Coulr](https://flathub.org/ru/apps/com.github.huluti.Coulr) - инструмент для получения кода цветов
- [Eyedropper](https://github.com/FineFindus/eyedropper) - инструмент для получения кода цветов для GNOME
- ksnip - Инструмент для создания и аннотирования снимков экрана
- [Gromit-MPX](https://github.com/bk138/gromit-mpx) - Инструмент для экранных аннотаций. Можете рисовать везде на экране, выделяя какую-то кнопку или область. (yay -S gromit-mpx)
- [pad.ws](https://github.com/pad-ws/pad.ws)

<a id="develope"></a>
# 💻 DEVELOPE [↑](#menu)

- [GitHUB Desktop](https://flathub.org/ru/apps/io.github.shiftey.Desktop)
- [Visual Studio Code](https://code.visualstudio.com/ "Редактор кода от Microsoft с поддержкой расширений, отладки и Git")
- [SQLite Studio](https://github.com/pawelsalawa/sqlitestudio/releases/tag/3.3.3) - менеджер баз данных SQLite
- [CyberPanel](https://cyberpanel.net/docs/installing-cyberpanel) - Панель управления веб-хостингом
- [Darling](https://www.darlinghq.org/) - run macOS software on Linux
- [Waydroid](https://waydro.id/) - ANDROID В КОРОБКЕ

<a id="games"></a>
# 🎮 GAMES [↑](#menu)

- [Five or More](https://wiki.gnome.org/Apps/Five%20or%20more) — игра Lines. ШАРИКИ
- [Kulki](https://flathub.org/ru/apps/net.jockx.Kulki) — игра Lines. ШАРИКИ
- quadrapassel - аналог классической советской игры «Тетрис».
- gweled - Складывание камней
- megamario - Mega Mario
- foobillard - трехмерный бильярд под Linux.
- dreamchess — трехмерные шахматы для Linux.
