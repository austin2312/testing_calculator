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
    712834.800        712834.8
    9999999999        9999999999

Negative Numbers Entered With Leading Minus Show As Typed
    [Documentation]    A leading '-' makes the number negative right away: the
    ...                display shows it as typed (raw input, so a trailing zero
    ...                is only simplified once '=' formats the value).
    -10                -10
    -22                -22
    -3.30              -3.30
    -9999999999        -9999999999

Sign After An Operator Is Displayed Immediately
    [Documentation]    '-' pressed after an operator shows a '-0' placeholder,
    ...                then the sign attaches to the digits as they are typed.
    6*-                -0
    6*-4               -4
    6*.                0.
    6*-0.5             -0.5

Negative Numbers Are Displayed After Equals Is Pressed
    [Documentation]    After '=', the result of the pending subtraction is shown
    ...                including its sign.
    [Template]        Verify Display After Input And Equals
    -10               -10
    -22               -22
    -3.30             -3.3
    -9999999999       -9999999999
