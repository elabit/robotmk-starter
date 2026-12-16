*** Settings ***
Documentation    Selectors for the exercise in this folder (https://shop.polymer-project.org).


*** Variables ***
# Category tabs in the header: tab name in double quotes after "shop-tab >>".
# Example: shop-tab >> text="Ladies T-Shirts"
# Article in the category list: article title in double quotes after "text=".
# Example: text="Ladies Mountain View T-Shirt"

# Article page: dropdown list "Size".
${SEL_SIZE_SELECT}          id=sizeSelect
# Article page: dropdown list "Quantity".
${SEL_QUANTITY_SELECT}      id=quantitySelect
# Article page: button "ADD TO CART".
${SEL_ADD_TO_CART}          text=ADD TO CART
# Dialog after "ADD TO CART": button "VIEW CART".
${SEL_VIEW_CART}            text=view cart
# Cart page: the visible cart with all items.
${SEL_CART}                 div.main-frame > div.subsection[visible]
