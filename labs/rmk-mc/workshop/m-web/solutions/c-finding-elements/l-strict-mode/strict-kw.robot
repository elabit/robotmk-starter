*** Settings ***
Resource        ../../../Resources/BrowserCommon.resource
Resource        ../../../c-finding-elements/l-strict-mode/selectors.resource

Suite Setup     Browser Init
Test Setup      Session Init    ${URL}


*** Variables ***
${URL}      https://robotframework.org


*** Test Cases ***
Click The First Link
    # scope=Test: strict mode is off only until the end of this test.
    # Without scope, the default is Suite: strict mode stays off for all following tests of the suite.
    Set Strict Mode    False    scope=Test
    Click    ${SEL_ALL_LINKS}
