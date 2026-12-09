*** Settings ***
Test Tags		setup	smoketest
Library			SeleniumLibrary
Library			RemoteSwingLibrary	debug=True

*** Test Cases ***
Robot Framework should work - BuiltIn
	Pass Execution	test has worked
	
Robot Framework should work - Selenium
	[Tags]			selenium
	Open Browser	browser=headlessfirefox
	
Robot Framework should work - RemoteSwing
	[Tags]			swing
	Start Application	myTestApp	java -cp out calculator.Main	timeout=360
#	Start Application	myTestApp	swing_hack.cmd