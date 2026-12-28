pragma Singleton
import QtQuick

Singleton {
    property bool launcherVisible: false
    property bool quickVisible: false
    property bool powerVisible: false

    function closeAll() {
        launcherVisible = false;
        quickVisible = false;
        powerVisible = false;
    }

    function toggleLauncher() {
        closeAll();
        launcherVisible = !launcherVisible;
    }

    function toggleQuick() {
        closeAll();
        quickVisible = !quickVisible;
    }

    function togglePower() {
        closeAll();
        powerVisible = !powerVisible;
    }
}
