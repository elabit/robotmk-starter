*** Settings ***
Resource        ../../../Resources/BrowserCommon.resource
Resource        ../../../c-page-actions/l-entering-text/selectors.resource

Suite Setup     Browser Init
Test Setup      Session Init    ${URL}


*** Variables ***
${URL}      https://playwright.dev


*** Test Cases ***
Quick Search On Playwright
    Click    ${SEL_SEARCH_BUTTON}
    Fill Text    ${SEL_SEARCH_INPUT}    download
    Keyboard Key    press    Enter

Delayed Search On Playwright
    # Send the shortcut "Control+k" to the navigation bar.
    # Playwright knows the modifier "Control", not "CTRL".
    Press Keys    ${SEL_NAVBAR}    Control+k
    Type Text    ${SEL_SEARCH_INPUT}    download    delay=400 ms
    Press Keys    ${SEL_SEARCH_INPUT}    Enter
