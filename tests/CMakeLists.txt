if (EC_INIT_DONE LESS 2)
    include(CTest)
    add_custom_target(check COMMAND CTEST_OUTPUT_ON_FAILURE=true ${CMAKE_CTEST_COMMAND})

    add_custom_target(test_execs)
    add_dependencies(check test_execs)

    if(BUILD_TESTING)
        add_test(NAME rpnpy-doctests COMMAND ${CMAKE_SOURCE_DIR}/tests/run-rpnpy-doctests.sh ${CMAKE_BINARY_DIR})
    endif()
endif()
