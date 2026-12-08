*** Settings ***
Documentation     Swing UI tests for the Java calculator.
...               Uses RemoteSwingLibrary to run SwingLibrary keywords against
...               the running Swing process from plain Python Robot Framework.
Library           RemoteSwingLibrary
Test Teardown     Ensure Application Should Close    10 s    System Exit    0

*** Variables ***
${OUT_DIR}        ${CURDIR}${/}..${/}..${/}out
${JAVA_CMD}       java

*** Test Cases ***
Pressing 0 Shows 0 In The Display
    Start Application    calculator    ${JAVA_CMD} -cp "${OUT_DIR}" calculator.Main swing
    Select Window        Calculator
    Push Button          button_0
    ${display}=    Get Text Field Value    display
    Should Be Equal As Strings    ${display}    0

Pressing 1 Then 0 Shows 10 In The Display
    Start Application    calculator    ${JAVA_CMD} -cp "${OUT_DIR}" calculator.Main swing
    Select Window        Calculator
    Push Button          button_1
    Push Button          button_0
    ${display}=    Get Text Field Value    display
    Should Be Equal As Strings    ${display}    10
