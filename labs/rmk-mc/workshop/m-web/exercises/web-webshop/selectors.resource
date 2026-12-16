*** Settings ***
Documentation    Selectors for the webshop exercise (https://practicesoftwaretesting.com).


*** Variables ***
# Top menu: link "Home".
${SEL_NAV_HOME}             data-test=nav-home
# Top menu: link "Sign in".
${SEL_NAV_SIGN_IN}          data-test=nav-sign-in
# Top menu after login: menu with the name of the user, for example "Bob Smith".
${SEL_NAV_USER_MENU}        data-test=nav-menu
# Top menu: cart icon. It is visible only when the cart contains items.
${SEL_NAV_CART}             data-test=nav-cart
# Top menu: number of items on the cart icon.
${SEL_CART_QUANTITY}        data-test=cart-quantity

# Login page: text field "Email address".
${SEL_LOGIN_EMAIL}          data-test=email
# Login page: text field "Password".
${SEL_LOGIN_PASSWORD}       data-test=password
# Login page: button "Login".
${SEL_LOGIN_SUBMIT}         data-test=login-submit

# Start page: search field above the product list.
${SEL_SEARCH_INPUT}         data-test=search-query
# Start page: button "Search".
${SEL_SEARCH_SUBMIT}        data-test=search-submit
# Start page: product names in the product list.
# Add a text selector for one product: ${SEL_PRODUCT_NAMES} >> text="Ear Protection"
${SEL_PRODUCT_NAMES}        data-test=product-name

# Product page: button "Add to cart".
${SEL_ADD_TO_CART}          data-test=add-to-cart

# Checkout, step "Cart": product names in the cart.
${SEL_CART_PRODUCT_TITLES}  data-test=product-title
# Checkout: button "Proceed to checkout" of step 1 (cart), step 2 (sign in), step 3 (billing address).
${SEL_PROCEED_1}            data-test=proceed-1
${SEL_PROCEED_2}            data-test=proceed-2
${SEL_PROCEED_3}            data-test=proceed-3

# Checkout, step "Billing Address": fields of the address.
${SEL_BILLING_COUNTRY}      data-test=country
${SEL_BILLING_POSTAL_CODE}  data-test=postal_code
${SEL_BILLING_HOUSE_NUMBER}     data-test=house_number
${SEL_BILLING_STREET}       data-test=street
${SEL_BILLING_CITY}         data-test=city
${SEL_BILLING_STATE}        data-test=state

# Checkout, step "Payment": dropdown list "Payment method".
${SEL_PAYMENT_METHOD}       data-test=payment-method
# Checkout, step "Payment": button "Confirm".
${SEL_FINISH}               data-test=finish
