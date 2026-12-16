*** Settings ***
Resource        ../../Resources/BrowserCommon.resource
# The file selectors.resource contains the selectors for this exercise.
Resource        selectors.resource

Suite Setup     Browser Init
Test Setup      Session Init    ${URL}


*** Variables ***
${URL}      https://sweetshop.netlify.app/sweets


*** Test Cases ***
Highlight Rainbow Dust Sweet
    # Task: Highlight the div with the class "card" that contains a sweet
    # with a name that starts with "Rainbow Dust".
    # -> Connect ${SEL_CARD} and ${SEL_RAINBOW_DUST_NAME} to a cascaded selector.
    # -> Compare your selector with ${SEL_RAINBOW_DUST_CARD}.
    No Operation
