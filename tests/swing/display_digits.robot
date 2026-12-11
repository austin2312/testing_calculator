*** Settings ***
Resource          swing.resource
Test Template     Verify Display After Input Without Equals

*** Test Cases ***
Digits 0-9 Are Displayed Correctly
    [Documentation]    Each digit button shows its digit on the display.
    FOR    ${digit}    IN RANGE    10
        ${digit}       ${digit}
    END

Typed Numbers Are Displayed Correctly
    [Documentation]    Multi-digit input, including leading decimal point handling
    ...                and trailing zeros of the input.
    10                10
    109               109
    1.09              1.09
    712834.8          712834.800
    9999999999        9999999999

Negative Numbers Are Displayed Without Sign Until Equals Is Pressed
    [Documentation]    While a subtraction is pending, the display shows only the
    ...                magnitude; the sign appears once '=' is pressed.
    10                -10
    22                -22
    3.3               -3.30
    9999999999        -9999999999

Negative Numbers Are Displayed After Equals Is Pressed
    [Documentation]    After '=', the result of the pending subtraction is shown
    ...                including its sign.
    [Template]        Verify Display After Input And Equals
    -10               -10
    -22               -22
    -3.3              -3.30
    -9999999999       -9999999999
