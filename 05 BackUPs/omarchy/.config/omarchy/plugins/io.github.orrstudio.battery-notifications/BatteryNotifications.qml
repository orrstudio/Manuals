import QtQuick
import Quickshell.Hyprland
import Quickshell.Io
import qs.Ui
import qs.Commons

BarWidget {
    id: root
    moduleName: "io.github.orrstudio.battery-notifications"

    readonly property string pluginDir: "/home/orr/.config/omarchy/plugins/io.github.orrstudio.battery-notifications"
    readonly property string serviceFile: "/home/orr/.config/systemd/user/omathy-battery-notifications.service"
    readonly property string daemonScript: pluginDir + "/battery-daemon.sh"

    Component.onCompleted: {
        root.checkSystemdService()
    }

    // Проверяет, есть ли уже systemd-сервис плагина.
    Process {
        id: checkProc
        command: ["test", "-f", root.serviceFile]
        onFinished: {
            if (exitCode !== 0) {
                root.setupSystemdService()
            }
        }
    }

    // Создаёт systemd-сервис плагина (без Wants=graphical-session.target),
    // перечитывает конфигурацию и запускает сервис.
    Process {
        id: setupProc
        command: [
            "bash", "-c",
            "set -e\n" +
            "mkdir -p $HOME/.config/systemd/user\n" +
            "cat > $HOME/.config/systemd/user/omathy-battery-notifications.service <<'EOF'\n" +
            "[Unit]\n" +
            "Description=Battery Sound Notifications (every 30s)\n" +
            "After=graphical-session.target\n" +
            "\n" +
            "[Service]\n" +
            "Type=simple\n" +
            "ExecStart=" + root.daemonScript + "\n" +
            "Restart=on-failure\n" +
            "RestartSec=5\n" +
            "\n" +
            "[Install]\n" +
            "WantedBy=default.target\n" +
            "EOF\n" +
            "systemctl --user daemon-reload\n" +
            "systemctl --user enable --now omathy-battery-notifications.service\n"
        ]
        onFinished: {
            console.log("battery-notifications: systemd service setup finished, code=" + exitCode)
        }
    }

    implicitWidth: 0
    implicitHeight: 0
}
