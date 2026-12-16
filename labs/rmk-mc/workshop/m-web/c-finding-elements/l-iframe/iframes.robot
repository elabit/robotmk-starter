*** Settings ***
Resource        ../../Resources/BrowserCommon.resource
# The file selectors.resource contains the selectors for this exercise.
Resource        selectors.resource

Suite Setup     Browser Init
Test Setup      Session Init    ${URL}


*** Variables ***
${URL}      https://iframe.robotmk.org


*** Test Cases ***
Highlight ELABIT Logo
    # Task: Highlight the ELABIT link inside the iFrame.
    # -> Connect ${SEL_IFRAME} and ${SEL_ELABIT_LINK} with ">>>".
    # -> Compare your selector with ${SEL_ELABIT_LINK_IN_IFRAME}.
    No Operation    # 🔴 Set a breakpoint here.
