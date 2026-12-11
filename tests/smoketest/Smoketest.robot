*** Settings ***
Resource           smoke.resource


*** Test Cases ***
Robot Framework Works - Builtin
    [Tags]    smoke
    Pass Execution    test has worked

Open And Close App - Selenium
    [Tags]      web    selenium
    Open Browser    browser=headlessfirefox
	Close Browser

Open And Close App - RemoteSwing
    [Tags]      swing
    Start Calculator
    Select Window    Calculator
	Close Calculator
