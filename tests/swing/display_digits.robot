*** Settings ***
Resource	swing.resource

Suite Setup		Start Application	calculator	java -cp out calculator.Main	timeout=360
Suite Teardown	Ensure Application Should Close    10 s    System Exit    0
Test Setup		Reset Calculator

	
*** Test Cases***
digits should be displayed correctly
	[Template]	Verify display after input without equals
	FOR		${number}	IN RANGE	10
		${number}	${number}
	END

typed numbers are displayed correctly
	[Template]	Verify display after input without equals
	10		10
	109		109
	1.09	1.09
	712834.8		712834.800
	9999999999		9999999999
	
negative numbers are displayed as positive until "equals" is pressed
	[Template]	Verify display after input without equals
	10		-10
	22		-22
	3.3		-3.30
	9999999999		-9999999999
	
negative numbers are displayed after "equals" is pressed
	[Template]	Verify display after input and equals
	-10		-10
	-22		-22
	-3.3	-3.30
	-9999999999		-9999999999