*** Settings ***
Resource  ../../../Resources/BrowserCommon.resource
Resource  ../../../c-assertions/l-assert-state/selectors.resource
Suite Setup  Browser Init
Test Setup  Session Init  ${URL}
Test Template  Verify Category "${category}" Is Visible

*** Variables ***
${URL}  https://ginandjuice.shop/catalog
@{CATEGORIES}  
...    Accessories  
...    Accompaniments
...    Books
...    Gin
...    Juice

*** Test Cases ***

Test Product Category Content
    FOR  ${category}  IN  @{CATEGORIES}
        ${category}
    END
    
*** Keywords ***

Verify Category "${category}" Is Visible
    Click  "${category}"
    Get Element States  "${category}"  contains  visible  enabled
    ...  message=The category ${category} is not visible/enabled!