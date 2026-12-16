*** Settings ***
Documentation       This suite tests the point of sale application in the Roboland theme park.

Resource            ../../Resources/BrowserCommon.resource
# The file selectors.resource contains the selectors for this exercise.
Resource            selectors.resource

Suite Setup         Browser Init
# -> Before each test, reset the park. Use a Test Setup keyword:
#    1. Session Init with the URL ${URL}reset
#    2. Click ${SEL_RESET_CONFIRM}


*** Variables ***
# -> Get your workspace at https://demo.robotmk.org/.
#    Write the URL of your workspace here, with "/" at the end.
#    Example: https://demo.robotmk.org/w/<your key>/
${URL}              ${EMPTY}


*** Test Cases ***
Order Arrives At Booth
    # -> Use the keyword "Open Booth" to open the till. The argument is "till".
    Open Booth    ...

    # -> Use the keyword "Order Item". The argument is the item to order.
    #    Order one Robo Burger and one Fries large.
    # Order Item
    # Order Item

    Submit Order

    # -> Use the keyword "Check Receipt". Make sure that the receipt shows both items
    #    and the total "10,80 €".
    Check Receipt

    # -> Use the keyword "Open Booth" to open the burger booth. The argument is "burger".
    Open Booth    ...

    # -> Use the keyword "Check Booth Queue". Make sure that the column "open" shows both items.
    Check Booth Queue


*** Keywords ***
Open Booth
    [Arguments]    ${booth}
    # -> Complete this keyword. Click the link of the booth in the navigation bar.
    #    Selector: css=[data-test="nav-${booth}"]    (example: ${SEL_NAV_TILL})
    No Operation

Order Item
    [Arguments]    ${sku}
    # -> Complete this keyword. Click the item button on the till.
    #    Selector: css=[data-test="item-${sku}"]    (example: ${SEL_ITEM_BURGER_CLASSIC})
    #    The sku of Robo Burger is "burger-classic". The sku of Fries large is "fries-large".
    No Operation

Submit Order
    # -> Complete this keyword. Use ${SEL_PLACE_ORDER}.
    No Operation

Check Receipt
    # -> Complete this keyword. Use the selectors that start with ${SEL_RECEIPT}.
    #    Close the receipt at the end. Use ${SEL_RECEIPT_CLOSE}.
    No Operation

Check Booth Queue
    # -> Complete this keyword. Use ${SEL_OPEN_TICKET_ITEMS}.
    #    The booth shows new orders after up to 2 seconds. Use an assertion that waits.
    No Operation
