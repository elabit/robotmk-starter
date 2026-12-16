*** Settings ***
Resource        ../../../Resources/BrowserCommon.resource
Resource        ../../../c-advanced/l-screenshots/selectors.resource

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
    Click    ${SEL_VIEW_CART}
    Take Screenshot    filename=EMBED    selector=${SEL_CART}
    Go To    ${URL}
