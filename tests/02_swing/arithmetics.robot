*** Settings ***
Resource          swing.resource
Test Template     Verify Display After Input And Equals


*** Test Cases ***
Basic Addition
    [Documentation]    	Whole numbers are added correctly, including carry beyond 32 bit.
    6+4					10                
    5+0					5                 	
    9999999999+1		10000000000

Basic Subtraction
    [Documentation]    	Subtraction across zero into negative numbers.
    0-4					-4                
    4-8					-4                
    0-0					0                 
    100-70				30                

Basic Multiplication
    [Documentation]    	Sign handling of multiplication results.
    4*3					12                
    -2*6				-12               
    99999*0				0                 
	-0*9999				0

Basic Division
    [Documentation]    	Division including division by zero, which shows Error.
    12/3				4                 
    -6/3				-2                
    24/0				Error             

Basic Fractions
    [Documentation]    	Results are rounded to 12 decimal places.
    1/3					0.333333333333    
	-10/9				-1.111111111111   
	-15/9				-1.666666666667  

Minus After An Operator Is A Sign
    [Documentation]    	'-' pressed after an operator, before any digit of the next
    ...                	number, is the sign of that number: '6 * - 4' is -24.
    6*-4				-24
    6+-4				2
    6--4				10
    6/-4				-1.5
    6*-4+3				-21
    2*-0.5				-1

Double Minus Acts As Plus
    [Documentation]    	A second '-' flips the sign back, so '--' acts as '+'.
    6*--4				24
    6---4				2

Minus After Decimal Point Negates The Fraction
    [Documentation]    	'. -' (a decimal point followed by '-', before any
    ...                	fractional digit) negates the number under construction:
    ...                	'. - 5' is -0.5.
    .-5					-0.5
    6*.-5				-3