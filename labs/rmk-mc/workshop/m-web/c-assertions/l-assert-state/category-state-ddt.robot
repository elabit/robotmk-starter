*** Settings ***
Resource            ../../Resources/BrowserCommon.resource
# The file selectors.resource contains the selectors for this exercise.
Resource            selectors.resource

Suite Setup         Browser Init
Test Setup          Session Init    ${URL}


*** Variables ***
${URL}              https://ginandjuice.shop/catalog
@{CATEGORIES}
...                 Accessories
...                 Accompaniments
...                 Books
...                 Gin
...                 Juice


*** Test Cases ***
Test Product Category Content
    FOR    ${category}    IN    @{CATEGORIES}
        Verify Category Is Visible    ${category}
    END


*** Keywords ***
Verify Category Is Visible
    [Arguments]    ${category}
    # -> Make sure that the category button is visible and enabled.
    #    The selector is the category name in double quotes: "${category}"
    #    If not, the test must fail with this message:
    #    "The category xxx is not visible/enabled!" (xxx = the category)
    No Operation
