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

# ALTERNAIVE: Use ${category} as embedded argument!

Test Product Category Content
    [Tags]    robot:continue-on-failure
    FOR  ${category}  IN  @{CATEGORIES}
        Verify Amount Of "${category}" category
    END
    
*** Keywords ***

Verify Amount Of "${category}" Category
    # Navigate to the category
    Click  "${category}"
    Get Element Count  
    ...    ${SEL_PRODUCT_TILES}  >=  3
    ...    message=Expected at least 3 articles in category ${category}, found {value}.