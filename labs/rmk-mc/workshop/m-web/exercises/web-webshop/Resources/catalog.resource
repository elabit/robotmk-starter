*** Settings ***
Resource          ../../../Resources/lib-Browser.resource
# The file selectors.resource contains the selectors for this exercise.
Resource          ../selectors.resource

*** Keywords ***

Add Items To Cart
    [Arguments]    @{items}
    FOR  ${item}    IN    @{items}
        Add Item To Cart    ${item}
    END

Add Item To Cart
    [Arguments]    ${product_name}
    No Operation
    # -> Search the product. Use ${SEL_SEARCH_INPUT} and ${SEL_SEARCH_SUBMIT}.
    # -> Click the product name. Use ${SEL_PRODUCT_NAMES} with a text selector.
    # -> Click ${SEL_ADD_TO_CART}.
    # -> Wait until ${SEL_CART_QUANTITY} shows the new number. If you do not wait, the shop can lose the item.
    # -> Go back to the start page with ${SEL_NAV_HOME}.

