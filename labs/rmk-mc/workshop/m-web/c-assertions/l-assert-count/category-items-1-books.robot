*** Settings ***
Resource        ../../Resources/BrowserCommon.resource
# The file selectors.resource contains the selectors for this exercise.
Resource        selectors.resource

Suite Setup     Browser Init
Test Setup      Session Init    ${URL}


*** Variables ***
${URL}      https://ginandjuice.shop/catalog


*** Test Cases ***
Book Category Should Contain Min 3 Articles
    # Task: Make sure that the category "Books" contains 3 or more products.
    # If not, the test must fail with this message:
    # "Expected at least 3 articles in category Books, found 1."

    # -> Click the category "Books". Use ${SEL_CATEGORY_BOOKS}.
    No Operation
    # -> Count the product tiles. Use ${SEL_PRODUCT_TILES}.
    #    Use the operator ">=" and a custom message with the category name.
    No Operation
