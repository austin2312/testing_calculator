*** Settings ***
Resource          swing.resource
Test Template     Verify Display After Input And Equals

*** Test Cases ***
Basic Addition
    [Documentation]    Whole numbers are added correctly, including carry beyond 32 bit.
    10                6+4
    5                 5+0
    10000000000       9999999999+1

Basic Subtraction
    [Documentation]    Subtraction across zero into negative numbers.
    -4                0-4
    -4                4-8
    0                 0-0
    30                100-70

Basic Multiplication
    [Documentation]    Sign handling of multiplication results.
    12                4*3
    -12               -2*6
    0                 99999*0

Basic Division
    [Documentation]    Division including division by zero, which shows Error.
    4                 12/3
    -2                -6/3
    Error             24/0

Basic Fractions
    [Documentation]    Results are rounded to 12 decimal places.
    0.333333333333    1/3
    -1.111111111111   -10/9

Pressing Minus After An Operator Replaces The Operator
    [Documentation]    Known limitation: there is no +/- button, so pressing '-'
    ...                after an operator replaces it. '6 * - 4' is evaluated as '6 - 4'.
    [Tags]            known-limitation
    [Template]        NONE
    Push Button       button_6
    Push Button       button_*
    Push Button       button_-
    Push Button       button_4
    Push Button       button_=
    Display Should Show    2
