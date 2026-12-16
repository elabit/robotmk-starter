*** Settings ***
Resource        ../../../Resources/BrowserCommon.resource
Resource        ../../../c-finding-elements/l-iframe/selectors.resource

Suite Setup     Browser Init
Test Setup      Session Init    ${URL}


*** Variables ***
${URL}      https://iframe.robotmk.org


*** Test Cases ***
Highlight ELABIT Logo
    # Approach 1: use the href attribute of the ELABIT link.
    Highlight Elements    iframe[name='rf-home'] >>> a[href*='elabit']
    # Approach 2: use the src attribute of the ELABIT logo image.
    Highlight Elements    iframe[name='rf-home'] >>> img[src*='elabit']
    # Approach 3: the selector from selectors.resource.
    Highlight Elements    ${SEL_ELABIT_LINK_IN_IFRAME}
