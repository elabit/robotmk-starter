*** Settings ***
Resource        ../../Resources/BrowserCommon.resource
# The file selectors.resource contains the selectors for this exercise.
Resource        selectors.resource

Suite Setup     Browser Init
Test Setup      Session Init    ${URL}


*** Variables ***
${URL}      https://coffee-cart.app


*** Test Cases ***
Order Two Coffee
    # -> Order one Espresso. Use ${SEL_ESPRESSO}.
    No Operation    # 🔴 Set a breakpoint here.
    # -> Order one Cafe Latte. Use ${SEL_CAFE_LATTE}.
    # -> Open the cart. Use ${SEL_CART_LINK}.
    # -> Remove both items with the "x" button to the right of each item.
    #    Use ${SEL_REMOVE_ESPRESSO} and ${SEL_REMOVE_CAFE_LATTE}.
