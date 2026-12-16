*** Settings ***
Resource        ../../../Resources/BrowserCommon.resource
Resource        ../../../c-page-actions/l-select-options/selectors.resource

Suite Setup     Browser Init
Test Setup      Session Init    ${URL}


*** Variables ***
${URL}      https://sampleapp.tricentis.com/101/app.php


*** Test Cases ***
Enter Vehicle Data
    Select Options By    ${SEL_MAKE}    value    BMW
    Select Options By    ${SEL_MODEL}    value    Motorcycle
    Fill Text    ${SEL_CYLINDER_CAPACITY}    1200
    Fill Text    ${SEL_ENGINE_PERFORMANCE}    88
    Fill Text    ${SEL_DATE_OF_MANUFACTURE}    12/04/1980
    Select Options By    ${SEL_NUMBER_OF_SEATS}    value    2
    # "Right Hand Drive" is not a real radio group.
    # The selector uses a relative XPath to find the option "No".
    Click    ${SEL_RIGHT_HAND_DRIVE_NO}
    Select Options By    ${SEL_NUMBER_OF_SEATS_MOTORCYCLE}    value    2
    Select Options By    ${SEL_FUEL}    value    Petrol
    Fill Text    ${SEL_LIST_PRICE}    23000
    Fill Text    ${SEL_ANNUAL_MILEAGE}    12000
