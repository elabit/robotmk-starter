*** Settings ***
Resource        ../../../Resources/BrowserCommon.resource
Resource        ../../../c-page-actions/l-clicking-elements/selectors.resource

Suite Setup     Browser Init
Test Setup      Session Init    ${URL}


*** Variables ***
${URL}      https://coffee-cart.app


*** Test Cases ***
Order Two Coffee
    # Remove each coffee with its own "x" button.
    Click    ${SEL_ESPRESSO}
    Click    ${SEL_CAFE_LATTE}
    Click    ${SEL_CART_LINK}
    Click    ${SEL_REMOVE_CAFE_LATTE}
    Click    ${SEL_REMOVE_ESPRESSO}

# ------------------------------
# The two tests below remove all coffees with a WHILE loop.

Order Two Coffee2
    # WHILE loop with "Get Element States".
    # The selector finds more than one button. Strict mode must be off.
    # scope=Test: strict mode is on again in the next test.
    Click    ${SEL_ESPRESSO}
    Click    ${SEL_CAFE_LATTE}
    Click    ${SEL_CAPPUCCINO}
    Click    ${SEL_AMERICANO}
    Click    ${SEL_CART_LINK}
    Set Strict Mode    ${False}    scope=Test
    ${exists}=    Get Element States    ${SEL_ALL_REMOVE_BUTTONS}    evaluate    'visible' in value.name
    WHILE    ${exists}
        Click    ${SEL_ALL_REMOVE_BUTTONS}
        ${exists}=    Get Element States    ${SEL_ALL_REMOVE_BUTTONS}    evaluate    'visible' in value.name
    END

Order Two Coffee3
    # WHILE loop with "Get Element Count". Strict mode stays on.
    Click    ${SEL_ESPRESSO}
    Click    ${SEL_CAFE_LATTE}
    Click    ${SEL_CAPPUCCINO}
    Click    ${SEL_AMERICANO}
    Click    ${SEL_CART_LINK}
    ${count}=    Get Element Count    ${SEL_ALL_REMOVE_BUTTONS}
    WHILE    ${count}
        Click    ${SEL_FIRST_REMOVE_BUTTON}
        ${count}=    Get Element Count    ${SEL_ALL_REMOVE_BUTTONS}
    END
