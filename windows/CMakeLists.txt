cmake_minimum_required(VERSION 3.14)
project(flutter_voice_commands LANGUAGES CXX)

set(BINARY_NAME "flutter_voice_commands_plugin")

cmake_policy(SET CMP0063 NEW)

set(CMAKE_INSTALL_RPATH "$ORIGIN/lib")

# Configure build options.
get_property(IS_MULTICONFIG GLOBAL PROPERTY GENERATOR_IS_MULTI_CONFIG)
if(IS_MULTICONFIG)
  set(CMAKE_CONFIGURATION_TYPES "Debug;Profile;Release"
    CACHE STRING "" FORCE)
else()
  if(NOT CMAKE_BUILD_TYPE AND NOT CMAKE_CONFIGURATION_TYPES)
    set(CMAKE_BUILD_TYPE "Release" CACHE
      STRING "Flutter build mode" FORCE)
    set_property(CACHE CMAKE_BUILD_TYPE PROPERTY STRINGS
      "Debug;Profile;Release")
  endif()
endif()

set(CMAKE_EXE_LINKER_FLAGS_PROFILE "${CMAKE_EXE_LINKER_FLAGS_RELEASE}")
set(CMAKE_SHARED_LINKER_FLAGS_PROFILE "${CMAKE_SHARED_LINKER_FLAGS_RELEASE}")
set(CMAKE_C_FLAGS_PROFILE "${CMAKE_C_FLAGS_RELEASE}")
set(CMAKE_CXX_FLAGS_PROFILE "${CMAKE_CXX_FLAGS_RELEASE}")

# Use colored output
set(CMAKE_COLOR_MAKEFILE ON)

# Enable Hot Reload
set(CMAKE_SHARED_LINKER_FLAGS "${CMAKE_SHARED_LINKER_FLAGS} /INCREMENTAL")

# Compilation settings
set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

# Add preprocessor definitions
target_compile_definitions(${BINARY_NAME} PRIVATE "$<$<CONFIG:Debug>:_DEBUG>")

# Disable Windows macros that collide with C++ standard library functions.
target_compile_definitions(${BINARY_NAME} PRIVATE
  "NOMINMAX"
  "WIN32_LEAN_AND_MEAN"
)

# Compiler flags
target_compile_options(${BINARY_NAME} PRIVATE
  /W4 /WX /wd"4100"
  /EHsc
  /utf-8
)

target_compile_options(${BINARY_NAME} PRIVATE "$<$<CONFIG:>:/MT>")
target_compile_options(${BINARY_NAME} PRIVATE "$<$<CONFIG:Debug>:/MTd>")
target_compile_options(${BINARY_NAME} PRIVATE "$<$<CONFIG:Profile>:/MT>")
target_compile_options(${BINARY_NAME} PRIVATE "$<$<CONFIG:Release>:/MT>")

# Linker flags
target_link_options(${BINARY_NAME} PRIVATE
  /INCREMENTAL
  /MANIFEST:NO
)

target_link_options(${BINARY_NAME} PRIVATE "$<$<CONFIG:>:/MANIFEST:NO>")
target_link_options(${BINARY_NAME} PRIVATE "$<$<CONFIG:Debug>:/MANIFEST:NO>")
target_link_options(${BINARY_NAME} PRIVATE "$<$<CONFIG:Profile>:/MANIFEST:NO>")
target_link_options(${BINARY_NAME} PRIVATE "$<$<CONFIG:Release>:/MANIFEST:NO>")

# Add the library target
add_library(${BINARY_NAME} SHARED
  "flutter_voice_commands_plugin.cpp"
  "flutter_voice_commands_plugin.h"
)

# Apply a standard set of build settings. This can be removed for plugins
# that want full control over build settings.
apply_standard_settings(${BINARY_NAME})

# Disable Windows macros that collide with C++ standard library functions.
target_compile_definitions(${BINARY_NAME} PRIVATE
  "NOMINMAX"
  "WIN32_LEAN_AND_MEAN"
)

# Compiler flags
target_compile_options(${BINARY_NAME} PRIVATE
  /W4 /WX /wd"4100"
  /EHsc
  /utf-8
)

# Linker flags
target_link_options(${BINARY_NAME} PRIVATE
  /INCREMENTAL
  /MANIFEST:NO
)

# List of absolute paths to libraries that should be bundled with the plugin.
# This list could contain prebuilt libraries, or libraries created by an
# external build process.
set(flutter_voice_commands_bundled_libraries
  ""
  PARENT_SCOPE
)
