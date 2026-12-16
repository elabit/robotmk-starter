*** Settings ***
Resource          ../../../Resources/lib-Browser.resource
# The file selectors.resource contains the selectors for this exercise.
Resource          ../selectors.resource

*** Keywords ***
Checkout
    Click          ${SEL_PROCEED_1}
    Click          ${SEL_PROCEED_2}
    Fill Billing Address
    Execute Payment
    
Fill Billing Address
    No Operation
    # -> Fill the address fields. Use the selectors that start with ${SEL_BILLING_}.
    # -> Click ${SEL_PROCEED_3}.

Execute Payment
    No Operation
    # -> Select a payment method. Use ${SEL_PAYMENT_METHOD}.
    # -> Click ${SEL_FINISH}.
