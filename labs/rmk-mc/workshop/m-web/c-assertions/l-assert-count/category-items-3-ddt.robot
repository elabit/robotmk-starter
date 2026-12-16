*** Settings ***
Resource        ../../Resources/BrowserCommon.resource
# The file selectors.resource contains the selectors for this exercise.
Resource        selectors.resource

Suite Setup     Browser Init
Test Setup      Session Init    ${URL}


*** Variables ***
${URL}      https://ginandjuice.shop/catalog


*** Test Cases ***
Test Product Category Content
    # Task: Check all categories with data-driven testing (Test Template).
    # -> Use the keyword from category-items-2-all.robot as template.
    No Operation


*** Keywords ***
