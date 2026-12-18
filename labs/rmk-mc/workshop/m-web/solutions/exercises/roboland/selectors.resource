*** Settings ***
Documentation    Selectors for the Roboland exercise (https://demo.robotmk.org/w/<your key>/).
...              The selectors are from the Roboland documentation. Roboland keeps them stable.


*** Variables ***
# Page "reset": button "Yes, reset". It resets orders and stock of your workspace.
${SEL_RESET_CONFIRM}                css=[data-test="reset-confirm"]

# Navigation bar at the top of each page: link to a booth.
# Pattern: css=[data-test="nav-<booth>"]    booth = till, burger, drinks, sweets, stock
${SEL_NAV_TILL}                     css=[data-test="nav-till"]
${SEL_NAV_BURGER}                   css=[data-test="nav-burger"]

# Till: item button in the grid. A click adds one item to the cart.
# Pattern: css=[data-test="item-<sku>"]
${SEL_ITEM_BURGER_CLASSIC}          css=[data-test="item-burger-classic"]
${SEL_ITEM_FRIES_LARGE}             css=[data-test="item-fries-large"]
# Till: total of the cart.
${SEL_CART_TOTAL}                   css=[data-test="cart-total"]
# Till: button "Place order". It submits the order and opens the receipt.
${SEL_PLACE_ORDER}                  css=[data-test="place-order"]

# Receipt (layer above the till).
${SEL_RECEIPT}                      css=[data-test="receipt-overlay"]
# Receipt: one row for each item. Pattern: css=[data-test="receipt-row"][data-sku="<sku>"]
${SEL_RECEIPT_ROW_BURGER_CLASSIC}   css=[data-test="receipt-row"][data-sku="burger-classic"]
${SEL_RECEIPT_ROW_FRIES_LARGE}      css=[data-test="receipt-row"][data-sku="fries-large"]
# Receipt: total of the order, for example "10,80 €".
${SEL_RECEIPT_TOTAL}                css=[data-test="order-total"]
# Receipt: button that closes the receipt.
${SEL_RECEIPT_CLOSE}                css=[data-test="receipt-close"]

# Booth: item names on the cards in the column "open".
# The selector finds one element for each card. Add a text selector for one item:
# ${SEL_OPEN_TICKET_ITEMS} >> text="Robo Burger"
${SEL_OPEN_TICKET_ITEMS}            css=[data-test="column-open"] >> css=[data-test="ticket-item"]
