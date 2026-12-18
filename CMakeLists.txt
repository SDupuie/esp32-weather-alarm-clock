cmake_minimum_required(VERSION 3.16)

set(PROJECT_VER "1.3.0")

# Release builds use separate, reproducible configurations. Leave the ordinary
# developer build and its editable sdkconfig alone.
if(DEFINED CLOCK_P4_REV)
    if(NOT CLOCK_P4_REV MATCHES "^(1|3)$")
        message(FATAL_ERROR "CLOCK_P4_REV must be 1 or 3")
    endif()
    set(SDKCONFIG "${CMAKE_BINARY_DIR}/sdkconfig")
    set(SDKCONFIG_DEFAULTS "${CMAKE_CURRENT_SOURCE_DIR}/sdkconfig.defaults")
    if(CLOCK_P4_REV STREQUAL "3")
        file(WRITE "${CMAKE_BINARY_DIR}/rev3.defaults"
            "CONFIG_ESP32P4_SELECTS_REV_LESS_V3=n\nCONFIG_ESP32P4_REV_MIN_300=y\n")
        list(APPEND SDKCONFIG_DEFAULTS "${CMAKE_BINARY_DIR}/rev3.defaults")
    endif()
endif()
include($ENV{IDF_PATH}/tools/cmake/project.cmake)
project(round_weather_display_esp32_p4)

if(DEFINED CLOCK_P4_REV AND NOT CONFIG_ESP_REV_MIN_FULL EQUAL "${CLOCK_P4_REV}00")
    message(FATAL_ERROR "Chip revision mismatch. Use a separate clean build directory for each revision.")
endif()
