####
# FeatherM4_FreeRTOS.cmake:
#
#
####
set(CMAKE_SYSTEM_NAME "Generic")
set(CMAKE_SYSTEM_PROCESSOR "arm")
set(CMAKE_CROSSCOMPILING 1)
set(FPRIME_PLATFORM "FeatherM4_FreeRTOS")
set(FPRIME_USE_BAREMETAL_SCHEDULER OFF)
set(ARDUINO_BUILD_PROPERTIES)

set(ARDUINO_FQBN "adafruit:samd:adafruit_feather_m4")
add_compile_options(-D_BOARD_FEATHERM4 -DUSE_BASIC_TIMER)

# feather-cdh: marker consumed by this repo's guarded library.cmake so its
# globally-scoped side effects (FreeRTOSConfig.h force-include, FreeRTOS lib
# registration, fprime-freertos Os pull-in) only fire on the Feather M4 build
# and never disturb the ESP32 / Desktop deployments that share library_locations.
set(FPRIME_TARGET_FEATHERM4 ON CACHE BOOL "Building the Feather M4 + FreeRTOS target")

# feather-cdh: use the single shared fprime-arduino fork at lib/fprime-arduino
# instead of a nested copy, so both deployments build from one source of truth.
# Toolchain files run before FPRIME_PROJECT_ROOT is defined, so use a path
# relative to this file: <root>/lib/fprime-featherm4-freertos/cmake/toolchain.
# Run the base arduino setup which should detect settings!
set(ARDUINO_SUPPORT_DIR "${CMAKE_CURRENT_LIST_DIR}/../../../fprime-arduino/cmake/toolchain/support")
include("${ARDUINO_SUPPORT_DIR}/arduino-support.cmake")