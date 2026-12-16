*** Settings ***
Resource        ../../Resources/BrowserCommon.resource
# The file selectors.resource contains the selectors for this exercise.
Resource        selectors.resource

Suite Setup     Browser Init
Test Setup      Session Init    ${URL}


*** Variables ***
${URL}      https://robotframework.org


*** Test Cases ***
Click The First Link
    # Step 1: Run the test. "Click" fails, because ${SEL_ALL_LINKS} finds many links.
    #         Read the error message in the log.
    # Step 2: -> Switch off strict mode before "Click". Use the keyword "Set Strict Mode".
    #         Use the argument scope=Test. Without it, strict mode stays off for the complete suite.
    #         Run the test again. "Click" now clicks the first link.
    Click    ${SEL_ALL_LINKS}    # 🔴 Set a breakpoint here.
