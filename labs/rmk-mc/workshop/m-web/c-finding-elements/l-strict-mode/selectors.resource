*** Settings ***
Documentation    Selectors for the exercises in this folder (https://robotframework.org).


*** Variables ***
# All links (<a>) on the page. This selector finds more than 200 elements.
# In strict mode, a keyword fails with this selector.
${SEL_ALL_LINKS}        a
