QT += widgets svg
CONFIG += c++17 console
TEMPLATE = app
TARGET = PlatformDemo
msvc: CONFIG += no_moc_predefs
SOURCES += main.cpp mainwindow.cpp platformservices.cpp
HEADERS += mainwindow.h platformservices.h
unix:!macx {
    QT += dbus
    DEFINES += USE_DBUS_NOTIFICATIONS
}
RESOURCES += resources.qrc
