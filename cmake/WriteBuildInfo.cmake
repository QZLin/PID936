execute_process(
    COMMAND "${OBJDUMP}" --all-headers --demangle --disassemble -M xw "${BINARY_FILE}"
    OUTPUT_FILE "${LISTING_FILE}"
    RESULT_VARIABLE objdump_result
)
if(NOT objdump_result EQUAL 0)
    message(FATAL_ERROR "objdump failed with exit code ${objdump_result}")
endif()

execute_process(
    COMMAND "${SIZE}" --format=berkeley "${BINARY_FILE}"
    OUTPUT_FILE "${SIZE_FILE}"
    RESULT_VARIABLE size_result
)
if(NOT size_result EQUAL 0)
    message(FATAL_ERROR "size failed with exit code ${size_result}")
endif()
