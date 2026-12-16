# Один набор проверок. Временный файл создаётся в папке сборки.
set(input "${CMAKE_CURRENT_BINARY_DIR}/c2-test.txt")

function(check id program text expected)
    file(WRITE "${input}" "${text}")
    execute_process(COMMAND "${program}" INPUT_FILE "${input}"
        OUTPUT_VARIABLE out ERROR_VARIABLE err RESULT_VARIABLE code)
    if(NOT code EQUAL 0 OR NOT out STREQUAL expected OR NOT err STREQUAL "")
        message(FATAL_ERROR "${id}: ожидали [${expected}], получили [${out}], stderr [${err}], код ${code}")
    endif()
    message(STATUS "${id}: OK")
endfunction()

check(workshop "${WORKSHOP}" "LEVEL;0\nLEVEL;100\nLEVEL;101\nLEVEL;abc\nLEVEL;24\n"
      "INPUT: LEVEL;0\nINPUT: LEVEL;100\nINPUT: LEVEL;101\nINPUT: LEVEL;abc\nINPUT: LEVEL;24\nLINES=5\n")
check(T01 "${LEVEL}" "LEVEL;0\n" "OK 0\n")
check(T02 "${LEVEL}" "LEVEL;100\n" "OK 100\n")
check(T03 "${LEVEL}" "LEVEL;101\n" "ERR RANGE\n")
check(T04 "${LEVEL}" "LEVEL;-1\n" "ERR RANGE\n")
check(T05 "${LEVEL}" "LEVEL;abc\n" "ERR FORMAT\n")
check(T06 "${LEVEL}" "\n" "ERR FORMAT\n")
check(T07 "${LEVEL}" "TEMP;24\n" "ERR TAG\n")
check(T08 "${LEVEL}" "LEVEL;101\nLEVEL;24\n" "ERR RANGE\nOK 24\n")

# Передаём имя отсутствующего файла как аргумент, а не через перенаправление.
execute_process(COMMAND "${LEVEL}" "${input}/absent.txt"
    OUTPUT_VARIABLE out ERROR_VARIABLE err RESULT_VARIABLE code)
if(NOT code EQUAL 1 OR NOT out STREQUAL "" OR NOT err STREQUAL "ERR FILE\n")
    message(FATAL_ERROR "T09: ожидали ERR FILE в stderr и код 1")
endif()
message(STATUS "T09: OK")

check(T10 "${LEVEL}" "" "")
check(T11-stdin "${LEVEL}" "LEVEL;24\n" "OK 24\n")
execute_process(COMMAND "${LEVEL}" "${input}"
    OUTPUT_VARIABLE out ERROR_VARIABLE err RESULT_VARIABLE code)
if(NOT code EQUAL 0 OR NOT out STREQUAL "OK 24\n" OR NOT err STREQUAL "")
    message(FATAL_ERROR "T11: при чтении файла ожидали OK 24")
endif()
message(STATUS "T11-file: OK")

check(T12 "${LEVEL}" "LEVEL;24;7\n" "ERR FORMAT\n")
check(T13 "${LEVEL}" "TEMP;abc\n" "ERR TAG\n")
check(T14 "${LEVEL}" "LEVEL;\n" "ERR FORMAT\n")
