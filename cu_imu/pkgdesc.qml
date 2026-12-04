import QtQuick 2.15

Item {
    property string pkgName: "CU IMU"
    property string pkgDescriptionMd: "README-gen.md"
    property string pkgLisp: "imu.lisp"
    property string pkgQml: "ui.qml"
    property bool pkgQmlIsFullscreen: false
    property string pkgOutput: "cu_imu.vescpkg"
    property string icon: "icon.svg"
    property string iconLight: "icon_light.svg"

    // Only for the Charged Up IMU board running its matching firmware
    function isCompatible (fwRxParams) {
        return fwRxParams.hw === "Express IMU";
    }
}
