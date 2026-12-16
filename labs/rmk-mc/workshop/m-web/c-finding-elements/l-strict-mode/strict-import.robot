*** Settings ***
# This suite imports the Browser library directly. It does not use BrowserCommon.resource.
# Step 2: -> Add the argument "strict=False" to the import.
Library         Browser
# The file selectors.resource contains the selectors for this exercise.
Resource        selectors.resource

Suite Setup     New Browser    chromium    headless=%{ROBOTMK_HEADLESS_HOST=false}
Test Setup      Open Page    ${URL}


*** Variables ***
${URL}      https://robotframework.org


*** Test Cases ***
Click The First Link
    # Step 1: Run the test. "Click" fails, because ${SEL_ALL_LINKS} finds many links.
    # Step 2: Change the library import (see above). Run the test again.
    Click    ${SEL_ALL_LINKS}


*** Keywords ***
Open Page
    [Arguments]    ${url}
    New Context    locale=en-US
    New Page    ${url}
