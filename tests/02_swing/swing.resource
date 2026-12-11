*** Settings ***
Library           RemoteSwingLibrary    debug=True
Library           String


*** Variables ***
# Absolute path of the built application (repo root / out), so the tests
# work no matter which directory robot is started from.
${APP_CLASSPATH}    ${CURDIR}${/}..${/}..${/}out


*** Keywords ***
Start Calculator
    Start Application    calculator    java -cp "${APP_CLASSPATH}" calculator.Main    timeout=360

Close Calculator
    Ensure Application Should Close    10 s    System Exit    0

Reset Calculator
    Select Window    Calculator
    Push Button    button_C

Type Input
    [Arguments]    ${input}
    @{characters}=    Split String To Characters    ${input}
    FOR    ${character}    IN    @{characters}
        Push Button    button_${character}
    END

Display Should Show
    [Arguments]    ${expected_text}
    ${displayed_text}=    Get Text Field Value    display
    Should Be Equal As Strings    ${displayed_text}    ${expected_text}

Verify Display After Input Without Equals
    [Arguments]    ${input_string}		${expected_text}
    Push Button    button_C
    Type Input    ${input_string}
    Display Should Show    ${expected_text}

Verify Display After Input And Equals
    [Arguments]    ${input_string}    ${expected_text}
    Push Button    button_C
    Type Input     ${input_string}
    Push Button    button_=
    Display Should Show    ${expected_text}
