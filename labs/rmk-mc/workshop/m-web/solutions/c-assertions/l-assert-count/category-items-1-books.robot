*** Settings ***
Resource  ../../../Resources/BrowserCommon.resource
Resource  ../../../c-assertions/l-assert-count/selectors.resource
Suite Setup  Browser Init
Test Setup  Session Init  ${URL}

*** Variables ***
${URL}  https://ginandjuice.shop/catalog

*** Test Cases ***

Book Category Should Contain Min 3 Articles
    VAR  ${category}  Books
    Click  ${SEL_CATEGORY_BOOKS}
    Get Element Count  
    ...    ${SEL_PRODUCT_TILES}  >=  3
    ...    message=Expected at least 3 articles in category ${category}, found {value}.
    


    

