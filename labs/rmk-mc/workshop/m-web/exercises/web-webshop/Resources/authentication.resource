*** Settings ***
Resource          ../../../Resources/lib-Browser.resource
# The file selectors.resource contains the selectors for this exercise.
Resource          ../selectors.resource

*** Keywords ***
Login As User
    [Arguments]    ${email}    ${password}    ${name}
    No Operation
    # -> Click ${SEL_NAV_SIGN_IN}.
    # -> Fill ${SEL_LOGIN_EMAIL} and ${SEL_LOGIN_PASSWORD}. Click ${SEL_LOGIN_SUBMIT}.
    # -> Make sure that ${SEL_NAV_USER_MENU} shows ${name}.