*** Settings ***
# strict=False switches off strict mode for the complete suite.
Library         Browser    strict=False
Resource        ../../../c-finding-elements/l-strict-mode/selectors.resource

Suite Setup     New Browser    chromium    headless=%{ROBOTMK_HEADLESS_HOST=false}
Test Setup      Open Page    ${URL}


*** Variables ***
${URL}      https://robotframework.org


*** Test Cases ***
Click The First Link
    Click    ${SEL_ALL_LINKS}


*** Keywords ***
Open Page
    [Arguments]    ${url}
    New Context    locale=en-US
    New Page    ${url}
