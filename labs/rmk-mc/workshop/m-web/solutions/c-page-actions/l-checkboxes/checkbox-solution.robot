*** Settings ***
Resource        ../../../Resources/BrowserCommon.resource
Resource        ../../../c-page-actions/l-checkboxes/selectors.resource

Suite Setup     Browser Init
Test Setup      Session Init    ${URL}


*** Variables ***
${URL}      https://the-internet.herokuapp.com/checkboxes


*** Test Cases ***
Toggle Checkbox
    ${checkbox2_checked}=    Get Checkbox State    ${SEL_CHECKBOX_2}
    IF    ${checkbox2_checked}
        Uncheck Checkbox    ${SEL_CHECKBOX_2}
    ELSE
        Check Checkbox    ${SEL_CHECKBOX_2}
    END
