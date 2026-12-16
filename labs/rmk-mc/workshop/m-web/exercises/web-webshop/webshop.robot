*** Settings ***
Documentation     Synthetic monitoring demo – Checkout flow (no payment)

Resource          ../../Resources/BrowserCommon.resource
# The file selectors.resource contains the selectors for this exercise.
Resource          selectors.resource
Resource          Resources/authentication.resource
Resource          Resources/catalog.resource
Resource          Resources/cart.resource
Resource          Resources/checkout.resource

Suite Setup       Browser Init
Test Setup        Session Init    ${BASE_URL}

*** Variables ***
# https://github.com/testsmith-io/practice-software-testing
${BASE_URL}       https://practicesoftwaretesting.com
${USER_EMAIL}     customer3@practicesoftwaretesting.com
${USER_PASSWORD}  pass123
${USER_NAME}      Bob Smith
${ITEMS_IN_CART}    0
@{ITEMS_TO_ADD}   Ear Protection    Safety Goggles

*** Test Cases ***
User Can Reach Checkout Page
    [Documentation]    Test if a logged-in user can add items to the cart.
    ...    Verify the cart items and perform the checkout.
    No Operation
    # -> Call "Login As User" from authentication.resource.
    #    Arguments: ${USER_EMAIL}, ${USER_PASSWORD}, ${USER_NAME}
    # -> Call "Add Items To Cart" from catalog.resource.
    #    Argument: @{ITEMS_TO_ADD}
    # -> Call "Open Cart" from cart.resource.
    # -> Call "Checkout" from checkout.resource.
