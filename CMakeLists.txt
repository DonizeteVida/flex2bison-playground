cmake_minimum_required(VERSION 3.10.0)
project(flex2bison-playground VERSION 0.1.0 LANGUAGES C)

set(CMAKE_C_STANDARD 23)
set(CMAKE_C_STANDARD_REQUIRED ON)
set(CMAKE_C_EXTENSIONS OFF)

if(APPLE AND DEFINED ENV{HOMEBREW_PREFIX})
    list(PREPEND CMAKE_PREFIX_PATH "$ENV{HOMEBREW_PREFIX}/opt/flex")
    list(PREPEND CMAKE_PREFIX_PATH "$ENV{HOMEBREW_PREFIX}/opt/bison")
endif()

find_package(FLEX REQUIRED)
find_package(BISON REQUIRED)

if(FLEX_FOUND AND NOT TARGET FLEX::fl)
    add_library(FLEX::fl INTERFACE IMPORTED)
    set_target_properties(
        FLEX::fl
        PROPERTIES
            INTERFACE_INCLUDE_DIRECTORIES "${FLEX_INCLUDE_DIRS}"
            INTERFACE_LINK_LIBRARIES "${FLEX_LIBRARIES}"
    )
endif()

function(simple_flex_target)
    flex_target(${ARGV0} ${ARGV0}.l ${CMAKE_CURRENT_BINARY_DIR}/${ARGV0}.yy.c)
    add_executable(${ARGV0} ${FLEX_${ARGV0}_OUTPUTS})
    target_link_libraries(${ARGV0} FLEX::fl)
endfunction()

function(flex_and_bison_target)
    flex_target(
        ${ARGV0}.lexer
        ${ARGV0}.l
        ${CMAKE_CURRENT_BINARY_DIR}/${ARGV0}.ll.c
        DEFINES_FILE
        ${CMAKE_CURRENT_BINARY_DIR}/${ARGV0}.ll.h
    )
    bison_target(
        ${ARGV0}.parser
        ${ARGV0}.y
        ${CMAKE_CURRENT_BINARY_DIR}/${ARGV0}.yy.c
        DEFINES_FILE
        ${CMAKE_CURRENT_BINARY_DIR}/${ARGV0}.yy.h
    )
    add_flex_bison_dependency(
        ${ARGV0}.lexer
        ${ARGV0}.parser
    )
    add_executable(
        ${ARGV0}
        ${FLEX_${ARGV0}.lexer_OUTPUTS}
        ${BISON_${ARGV0}.parser_OUTPUTS}
    )
    target_link_libraries(
        ${ARGV0}
        FLEX::fl
    )
endfunction()

flex_and_bison_target(0001_calculator)