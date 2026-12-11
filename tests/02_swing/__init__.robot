*** Settings ***
Resource          swing.resource
Suite Setup       Start Calculator
Suite Teardown    Close Calculator
Test Setup        Reset Calculator
Test Tags         swing
