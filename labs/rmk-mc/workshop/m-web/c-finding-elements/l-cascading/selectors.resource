*** Settings ***
Documentation    Selectors for the exercise in this folder (https://sweetshop.netlify.app/sweets).


*** Variables ***
# Product cards on the sweets page. This selector finds all 16 cards.
${SEL_CARD}                     div.card

# Name of the sweet "Rainbow Dust ..." (paragraph text that starts with "Rainbow Dust").
${SEL_RAINBOW_DUST_NAME}        //p[starts-with(text(),'Rainbow Dust')]

# Card of the sweet "Rainbow Dust ...".
# The cascaded selector finds the card that contains the name.
# The "*" marks the part of the chain that the selector returns: the card, not the name.
${SEL_RAINBOW_DUST_CARD}        *css=${SEL_CARD} >> ${SEL_RAINBOW_DUST_NAME}
