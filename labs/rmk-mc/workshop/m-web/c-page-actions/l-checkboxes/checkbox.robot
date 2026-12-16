*** Settings ***
Resource        ../../Resources/BrowserCommon.resource
# The file selectors.resource contains the selectors for this exercise.
Resource        selectors.resource

Suite Setup     Browser Init
Test Setup      Session Init    ${URL}


*** Variables ***
${URL}      https://the-internet.herokuapp.com/checkboxes


*** Test Cases ***
Toggle Checkbox
    # -> Read the state of checkbox 2. Use ${SEL_CHECKBOX_2}.
    # -> If checkbox 2 is not checked, check it.
    # -> If checkbox 2 is checked, uncheck it.
    No Operation    # 🔴 Set a breakpoint here.
