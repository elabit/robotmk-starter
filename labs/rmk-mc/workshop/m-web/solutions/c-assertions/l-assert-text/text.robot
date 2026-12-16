*** Settings ***
Resource  ../../../Resources/BrowserCommon.resource
Resource  ../../../c-assertions/l-assert-text/selectors.resource
Suite Setup  Browser Init
Test Setup  Session Init  ${URL}


*** Variables ***
${URL}  https://ginandjuice.shop/

*** Test Cases ***

Gin Book Is Second Product On Start Page
    Get Element States  ${SEL_SECOND_PRODUCT}  contains  visible
    Get Text   ${SEL_SECOND_PRODUCT}  matches  (?i)create your own cocktail

Copyright Verification
    Get Text   ${SEL_COPYRIGHT}  ==  © 2023 PortSwigger Ltd.



    

