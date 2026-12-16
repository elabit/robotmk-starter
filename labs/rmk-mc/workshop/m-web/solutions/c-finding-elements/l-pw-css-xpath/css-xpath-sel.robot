*** Settings ***
Resource  ../../../Resources/BrowserCommon.resource
Resource  ../../../c-finding-elements/l-pw-css-xpath/selectors.resource
Suite Setup  Browser Init
Test Setup  Session Init  ${URL}

*** Variables ***
${URL}  https://todomvc.com/examples/vue/dist/#/

*** Test Cases ***

XPath And CSS Selectors In Action 
    #### Task 1 
    # Using a CSS selector (implicit)
    Highlight Elements  input[placeholder='What needs to be done?']
    # explicit use of CSS with css=
    Highlight Elements  css=input[placeholder='What needs to be done?']

    #### Task 2
    # Using a XPath selector (starts with /)
    Highlight Elements  //h1
    # explicit use of XPath
    Highlight Elements  xpath=//h1
    
    #### Task 3
    Highlight Elements  aside.learn   # CSS
    Highlight Elements  //aside[@class='learn']   # XPath

    #### With the selectors from selectors.resource
    Highlight Elements  ${SEL_TODO_INPUT_XPATH}
    Highlight Elements  ${SEL_HEADLINE_CSS}
    Highlight Elements  ${SEL_LEARN_AREA_XPATH}
