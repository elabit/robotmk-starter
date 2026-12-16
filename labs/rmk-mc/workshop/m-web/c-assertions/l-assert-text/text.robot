*** Settings ***
Resource        ../../Resources/BrowserCommon.resource
# The file selectors.resource contains the selectors for this exercise.
Resource        selectors.resource

Suite Setup     Browser Init
Test Setup      Session Init    ${URL}


*** Variables ***
${URL}      https://ginandjuice.shop/


*** Test Cases ***
Gin Book Is Second Product On Start Page
    # -> Make sure that product 2 is visible. Use ${SEL_SECOND_PRODUCT}.
    # -> Make sure that the text of product 2 contains "Create Your Own Cocktail".
    No Operation    # 🔴 Set a breakpoint here.

Copyright Verification
    # -> Make sure that the copyright text is "© 2023 PortSwigger Ltd.". Use ${SEL_COPYRIGHT}.
    No Operation    # 🔴 Set a breakpoint here.
