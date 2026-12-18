*** Settings ***
Documentation       This suite tests the point of sale application in the Roboland theme park.

Resource            ../../../Resources/BrowserCommon.resource
# The file selectors.resource contains the selectors for this exercise.
Resource            selectors.resource

Suite Setup         Browser Init
# Before each test, reset the park.
Test Setup          Reset Park


*** Variables ***
# -> Get your workspace at https://demo.robotmk.org/.
#    Write the URL of your workspace here, with "/" at the end.
#    Example: https://demo.robotmk.org/w/<your key>/
${URL}              ${EMPTY}


*** Test Cases ***
Order Arrives At Booth
    Open Booth    till
    Order Item    burger-classic
    Order Item    fries-large
    Submit Order
    Check Receipt
    Open Booth    burger
    Check Booth Queue


*** Keywords ***
Reset Park
    [Documentation]    Open the page "reset" and confirm. Orders and stock of the workspace are reset.
    Session Init    ${URL}reset
    Click    ${SEL_RESET_CONFIRM}

Open Booth
    [Documentation]    Click the link of the booth in the navigation bar.
    [Arguments]    ${booth}
    Click    css=[data-test="nav-${booth}"]

Order Item
    [Documentation]    Click the item button on the till. One click adds one item to the cart.
    [Arguments]    ${sku}
    Click    css=[data-test="item-${sku}"]

Submit Order
    [Documentation]    Submit the order. The receipt opens.
    Click    ${SEL_PLACE_ORDER}

Check Receipt
    [Documentation]    Check that the receipt shows both items and the total. Then close the receipt.
    Wait For Elements State    ${SEL_RECEIPT}    visible
    Get Text    ${SEL_RECEIPT_ROW_BURGER_CLASSIC}    contains    Robo Burger
    Get Text    ${SEL_RECEIPT_ROW_FRIES_LARGE}    contains    Fries
    Get Text    ${SEL_RECEIPT_TOTAL}    ==    10,80 €
    Click    ${SEL_RECEIPT_CLOSE}
    Wait For Elements State    ${SEL_RECEIPT}    detached

Check Booth Queue
    [Documentation]    Check that the column "open" shows both items.
    ...    The booth shows new orders after up to 2 seconds. Wait For Elements State waits up to the
    ...    browser timeout (10 s).
    Wait For Elements State    ${SEL_OPEN_TICKET_ITEMS} >> text="Robo Burger"    visible
    Wait For Elements State    ${SEL_OPEN_TICKET_ITEMS} >> text="Fries large"    visible
