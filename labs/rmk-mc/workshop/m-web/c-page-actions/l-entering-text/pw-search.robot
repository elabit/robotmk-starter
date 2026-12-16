*** Settings ***
Resource        ../../Resources/BrowserCommon.resource
# The file selectors.resource contains the selectors for this exercise.
Resource        selectors.resource

Suite Setup     Browser Init
Test Setup      Session Init    ${URL}


*** Variables ***
${URL}      https://playwright.dev


*** Test Cases ***
Quick Search On Playwright
    # -> Click the search button. Use ${SEL_SEARCH_BUTTON}.
    No Operation    # 🔴 Set a breakpoint here.
    # -> Fill the text "download" into the search field in one step. Use ${SEL_SEARCH_INPUT}.
    # -> Press the key "Enter" with the keyword "Keyboard Key".

Delayed Search On Playwright
    # -> Send the shortcut "Control+k" to the navigation bar. This opens the search field.
    #    Use ${SEL_NAVBAR}. Note: Playwright knows the modifier "Control", not "CTRL".
    No Operation
    # -> Type the text "download" into the search field, key by key, with a delay of 400 ms.
    #    Use ${SEL_SEARCH_INPUT}.
    # -> Send the key "Enter" to the search field with the keyword "Press Keys".
