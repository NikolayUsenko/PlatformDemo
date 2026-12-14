cmake_minimum_required(VERSION 3.16)
project(PlatformDemo VERSION 1.0.0 LANGUAGES CXX)
set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
find_package(Qt6 6.3 REQUIRED COMPONENTS Widgets Svg)
qt_standard_project_setup()
qt_add_executable(PlatformDemo
    main.cpp
    mainwindow.cpp
    mainwindow.h
    platformservices.cpp
    platformservices.h
)
target_link_libraries(PlatformDemo PRIVATE Qt6::Widgets Qt6::Svg)
qt_add_resources(PlatformDemo "app_files" PREFIX "/" FILES icons/app.svg text/hotkeys.txt)
if(MSVC)
    target_compile_options(PlatformDemo PRIVATE /utf-8)
endif()
install(TARGETS PlatformDemo RUNTIME DESTINATION bin)
if(UNIX AND NOT APPLE)
    find_package(Qt6 REQUIRED COMPONENTS DBus)
    target_link_libraries(PlatformDemo PRIVATE Qt6::DBus)
    target_compile_definitions(PlatformDemo PRIVATE USE_DBUS_NOTIFICATIONS)
endif()
qt_generate_deploy_app_script(
    TARGET PlatformDemo
    OUTPUT_SCRIPT deploy_script
    NO_UNSUPPORTED_PLATFORM_ERROR
)
install(SCRIPT ${deploy_script})
