*** Settings ***
Resource           ../web/web.resource
Resource           ../swing/swing.resource

*** Test Cases ***
Robot Framework Works - Builtin
    [Tags]    smoke
    Pass Execution    test has worked

Open And Close App - Selenium
    [Tags]      web    selenium
    [Teardown]  Close Browser
    Open Browser    browser=headlessfirefox

Open And Close App - RemoteSwing
    [Tags]      swing
    [Setup]     Start Calculator
    [Teardown]  Close Calculator
    Select Window    Calculator
