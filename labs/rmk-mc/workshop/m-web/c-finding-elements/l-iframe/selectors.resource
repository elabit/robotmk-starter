*** Settings ***
Documentation    Selectors for the exercise in this folder (https://iframe.robotmk.org).


*** Variables ***
# iFrame "rf-home". The iFrame shows the page https://robotframework.org.
${SEL_IFRAME}                   iframe[name='rf-home']

# ELABIT link in the sponsor list. The link contains the ELABIT logo.
# This selector is valid only inside the iFrame.
${SEL_ELABIT_LINK}              a[href*='elabit']

# ELABIT link, found from the main page through the iFrame.
# ">>>" connects the iFrame selector and the selector inside the iFrame.
${SEL_ELABIT_LINK_IN_IFRAME}    ${SEL_IFRAME} >>> ${SEL_ELABIT_LINK}
