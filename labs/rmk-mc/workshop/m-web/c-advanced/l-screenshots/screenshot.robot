*** Settings ***
Resource        ../../Resources/BrowserCommon.resource
# The file selectors.resource contains the selectors for this exercise.
Resource        selectors.resource

Suite Setup     Browser Init
Test Setup      Session Init    ${URL}


*** Variables ***
${URL}      https://shop.polymer-project.org


*** Test Cases ***
Polymer Shop Orders
    [Template]    Add To Cart
    Ladies T-Shirts    Ladies Mountain View T-Shirt    S    1
    Ladies T-Shirts    Women's Android Heart T-Shirt    S    1
    Men's Outerwear    Android Nylon Packable Jacket    XL    2
    Ladies Outerwear    Ladies Pullover L/S Hood    L    2
    Ladies Outerwear    Ladies Voyage Fleece Jacket    L    1


*** Keywords ***
Add To Cart
    [Arguments]    ${tabname}    ${article_title}    ${size}    ${quantity}
    Click    shop-tab >> text="${tabname}"
    Click    text="${article_title}"
    Select Options By    ${SEL_SIZE_SELECT}    value    ${size}
    Select Options By    ${SEL_QUANTITY_SELECT}    value    ${quantity}
    Click    ${SEL_ADD_TO_CART}

    # -> Open the cart. Use ${SEL_VIEW_CART}.
    # -> Take a screenshot of the cart. Embed it in the log. Use ${SEL_CART}.

    # Go back to the start page for the next article.
    Go To    ${URL}
