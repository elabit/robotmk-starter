*** Settings ***
Resource        ../../Resources/BrowserCommon.resource
# The file selectors.resource contains the selectors for this exercise.
Resource        selectors.resource

Suite Setup     Browser Init
Test Setup      Session Init    ${URL}


*** Variables ***
${URL}      https://todomvc.com/examples/vue/dist/#/


*** Test Cases ***
XPath And CSS Selectors In Action
    # Task: Highlight these elements on the todo page.
    # Use the keyword "Highlight Elements". Do it once with CSS and once with XPath.
    # 1. Input field for a new todo:    ${SEL_TODO_INPUT_CSS}    ${SEL_TODO_INPUT_XPATH}
    # 2. Headline <h1>:                 ${SEL_HEADLINE_CSS}      ${SEL_HEADLINE_XPATH}
    # 3. White <aside> area on the left: ${SEL_LEARN_AREA_CSS}   ${SEL_LEARN_AREA_XPATH}
    No Operation
