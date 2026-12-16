*** Settings ***
Documentation    Selectors for the exercise in this folder (https://coffee-cart.app).


*** Variables ***
# Coffee cups on the menu page. A click adds one coffee to the cart.
${SEL_ESPRESSO}                 data-test=Espresso
${SEL_CAFE_LATTE}               data-test=Cafe_Latte
${SEL_CAPPUCCINO}               data-test=Cappuccino
${SEL_AMERICANO}                data-test=Americano

# Link "cart (n)" in the top menu. It opens the cart page.
${SEL_CART_LINK}                [aria-label='Cart page']

# Cart page: button "x" to the right of an item. It removes all coffees of this type.
${SEL_REMOVE_ESPRESSO}          [aria-label='Remove all Espresso']
${SEL_REMOVE_CAFE_LATTE}        [aria-label='Remove all Cafe Latte']

# Cart page: all "x" buttons. This selector finds one button for each item.
${SEL_ALL_REMOVE_BUTTONS}       button.delete

# Cart page: the first "x" button.
${SEL_FIRST_REMOVE_BUTTON}      (//button[@class='delete'])[1]
