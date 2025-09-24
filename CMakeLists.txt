cmake_minimum_required(VERSION 3.16)

project(CalculatorApp LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_AUTOMOC ON)

find_package(Qt6 REQUIRED COMPONENTS Core Quick QuickControls2)

# Ресурсы
qt_add_resources(QRC_FILES qml.qrc)

# Создание исполняемого файла
qt_add_executable(CalculatorApp
    main.cpp
    Calculator.cpp
    Calculator.h
    ${QRC_FILES}   # Добавляем ресурсы сразу в sources
)

# Линковка
target_link_libraries(CalculatorApp
    PRIVATE
        Qt6::Core
        Qt6::Quick
        Qt6::QuickControls2
)
