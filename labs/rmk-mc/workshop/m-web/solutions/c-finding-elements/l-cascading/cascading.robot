*** Settings ***
Resource        ../../../Resources/BrowserCommon.resource
Resource        ../../../c-finding-elements/l-cascading/selectors.resource

Suite Setup     Browser Init
Test Setup      Session Init    ${URL}


*** Variables ***
${URL}      https://sweetshop.netlify.app/sweets


*** Test Cases ***
Highlight Rainbow Dust Sweet
    # Cascaded selectors: https://marketsquare.github.io/robotframework-browser/Browser.html#Finding%20elements
    # Option 1: CSS for the card, XPath "starts-with" for the name.
    Highlight Elements    *css=div.card >> //p[starts-with(text(),'Rainbow Dust')]
    # Option 2: CSS for the card, text strategy with a regular expression for the name.
    Highlight Elements    *css=div.card >> text=/^Rainbow Dust.*/
    # Option 3: CSS for the card, XPath "contains" for the name.
    Highlight Elements    *css=div.card >> //p[contains(text(),'Rainbow Dust')]
    # Option 4: the selector from selectors.resource.
    Highlight Elements    ${SEL_RAINBOW_DUST_CARD}
