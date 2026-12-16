*** Settings ***
Resource          ../../../Resources/lib-Browser.resource
# The file selectors.resource contains the selectors for this exercise.
Resource          ../selectors.resource

*** Keywords ***
Open Cart
    No Operation
    # -> Click ${SEL_NAV_CART}.
    # -> Make sure that ${SEL_CART_PRODUCT_TITLES} shows the items.