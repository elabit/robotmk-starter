*** Settings ***
Resource        ../../Resources/BrowserCommon.resource
# The file selectors.resource contains the selectors for this exercise.
Resource        selectors.resource

Suite Setup     Browser Init
Test Setup      Session Init    ${URL}


*** Variables ***
${URL}      https://ginandjuice.shop/catalog
# -> Create a list variable with all categories:
#    Accessories, Accompaniments, Books, Gin, Juice


*** Test Cases ***
Every Category Should Contain Min 3 Articles
    # Task: Extend the test from category-items-1-books.robot. Check all categories.
    # -> Create the list variable in the Variables section.
    # -> Loop over the categories. Call the keyword "Verify Amount Of Category" for each category.
    # -> Add the tag "robot:continue-on-failure".
    #    Then the test checks all categories, also if one category fails.
    No Operation


*** Keywords ***
# -> Create the keyword "Verify Amount Of Category".
#    Argument: the category.
#    Click the category. The selector is the category name in double quotes: "${category}"
#    Count the product tiles. Use ${SEL_PRODUCT_TILES}.
