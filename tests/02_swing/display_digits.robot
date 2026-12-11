*** Settings ***
Resource          swing.resource
Test Template     Verify Display After Input Without Equals

*** Test Cases ***
Digits 0-9 Are Displayed Correctly
    [Documentation]    Each digit button shows its digit on the display.
    FOR    ${digit}    IN RANGE    10
        ${digit}       ${digit}
    END

Typed Numbers Are Displayed as is
    [Documentation]    Multi-digit input, including leading decimal point handling
    ...                and trailing zeros of the input.
    10                10
    109               109
    1.09              1.09
    712834.800        712834.800
    9999999999        9999999999

Typed Numbers Are Displayed as is with sign
    [Documentation]    While a Number is being typed, the display shows the
    ...                number with sign. Trailing zeroes after the decimal separator are not cut off yet. Sign flipping is handled.
    -10                -10
    -22                -22
    -3.30              -3.30
    -9999999999        -9999999999
	--12.00			   12.00
	---4				-4
	

Trailing Zeroes After Decimal Separator Are Cut Off After Number Is Completed
    [Documentation]    	After '=', the Number is formatted
    [Template]        	Verify Display After Input And Equals
    -10               	-10
    -22               	-22
    -3.30             	-3.3
    -9999999999       	-9999999999
	712834.800        	712834.8
	1.09              	1.09
	--12.00			  	12
	---4				-4