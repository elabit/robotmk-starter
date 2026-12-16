*** Settings ***
Resource  ../../../Resources/BrowserCommon.resource
Resource  ../../../c-assertions/l-assert-count/selectors.resource
Suite Setup  Browser Init
Test Setup  Session Init  ${URL}

*** Variables ***
${URL}  https://ginandjuice.shop/catalog
@{CATEGORIES}  
...    Accessories  
...    Accompaniments
...    Books
...    Gin
...    Juice

*** Test Cases ***

Every Category Should Contain Min 3 Articles
    [Tags]    robot:continue-on-failure
    FOR  ${category}  IN  @{CATEGORIES}
        Verify Amount Of Category  ${category}
    END
    
*** Keywords ***

Verify Amount Of Category
    [Arguments]  ${category}
    Click  "${category}"
    Get Element Count  
    ...    ${SEL_PRODUCT_TILES}  >=  3
    ...    message=Expected at least 3 articles in category ${category}, found {value}.