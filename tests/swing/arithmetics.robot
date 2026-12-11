*** Settings ***
Resource	swing.resource

Suite Setup		Start Application	calculator	java -cp out calculator.Main	timeout=360
Suite Teardown	Ensure Application Should Close    10 s    System Exit    0
Test Setup		Reset Calculator
Test Template	Verify display after input and equals


*** Test Cases***
Basic Addition
	10		6+4
	5		5+0
	10000000000	9999999999+1
	
Basic Substraction
	-4		0-4
	-4		4-8
	0		0-0
	30		100-70
		
Basic Multiplication
	12		4*3
	-12		-2*6
	-24		6*-4
	200		-10*-20
	0		99999*0

Basic Division
	4		12/3
	-2		-6/3
	-4		16/-4
	Error	24/0
	Error	24/-0
	
Basic Fractions
	0.333333333333	1/3
	-0.5			1/-2
	1.111111111111	10/9