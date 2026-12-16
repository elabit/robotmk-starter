*** Settings ***
Resource  ../../../Resources/BrowserCommon.resource
Resource  ../../../c-assertions/l-assert-count/selectors.resource
Suite Setup  Browser Init
Test Setup  Session Init  ${URL}
# Define a template keyword with embedded argument,
# executed for each iteration
Test Template  Verify Amount Of "${category}" Category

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
    # Leveraging "Template with FOR loops": executes the template keyword for each iteration
    # https://robotframework.org/robotframework/latest/RobotFrameworkUserGuide.html#templates-with-for-loops
    # https://robotframework.org/robotframework/latest/RobotFrameworkUserGuide.html#all-top-level-keywords-are-executed-when-tests-have-templates
    # In this mode, continue-on-failure is enabled by default
    FOR  ${category}  IN  @{CATEGORIES}
        ${category}
    END
    
*** Keywords ***

Verify Amount Of "${category}" Category
    # Navigate to the category
    Click  "${category}"
    Get Element Count  
    ...    ${SEL_PRODUCT_TILES}  >=  3
    ...    message=Expected at least 3 articles in category ${category}, found {value}.