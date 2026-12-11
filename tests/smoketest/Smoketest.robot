*** Settings ***
Resource	../web/web.resource
Resource	../swing/swing.resource

*** Test Cases ***
robot framework works - builtin
	Pass Execution	test has worked
	
open and close app - Selenium
	[Tags]			web		selenium
	[Teardown]		Close Browser
	Open Browser	browser=headlessfirefox
	
open and close app - RemoteSwing
	[Tags]				swing
	[Teardown]			Ensure Application Should Close    10 s    System Exit    0
	Start Application	calculator	java -cp out calculator.Main	timeout=360