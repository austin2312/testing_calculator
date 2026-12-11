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

Type Digits
    [Arguments]    ${digits}
    @{characters}=    Split String To Characters    ${digits}
    FOR    ${character}    IN    @{characters}
        Push Button    button_${character}
    END

Display Should Show
    [Arguments]    ${expected_text}
    ${displayed_text}=    Get Text Field Value    display
    Should Be Equal As Strings    ${displayed_text}    ${expected_text}

Verify Display After Input Without Equals
    [Arguments]    ${expected_text}    ${digits_string}
    Push Button    button_C
    Type Digits    ${digits_string}
    Display Should Show    ${expected_text}

Verify Display After Input And Equals
    [Arguments]    ${expected_text}    ${digits_string}
    Push Button    button_C
    Type Digits    ${digits_string}
    Push Button    button_=
    Display Should Show    ${expected_text}
