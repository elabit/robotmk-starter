*** Settings ***
Documentation    Selectors for the exercise in this folder (https://playwright.dev).


*** Variables ***
# Button "Search" in the top right corner. A click opens the search dialog.
${SEL_SEARCH_BUTTON}        button.DocSearch-Button

# Text field in the search dialog. It is available only when the search dialog is open.
${SEL_SEARCH_INPUT}         input#docsearch-input

# Navigation bar at the top of the page. Send the shortcut "CTRL+K" to this element.
${SEL_NAVBAR}               nav
