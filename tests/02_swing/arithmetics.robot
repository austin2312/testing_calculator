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
	34.-13				21

Basic Multiplication
    [Documentation]    	Sign handling of multiplication results.
    4*3					12                
    -2*6				-12               
    99999*0				0                 
	-0*9999				0
	6*-4				-24
	123.*3				369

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
	
Minus following an Operator
	15+-3				12
	43*-2				-86
	34/-17				-2
	-15/-10				1.5
	4---4				0
	15----5				20
	-16*--4				-64
	--4*---2			-8
	---3*---2			6
	
Operator following the Separator
	14.*3				42
	15./3				5
	32.+43.				75
	16.-26.				-10