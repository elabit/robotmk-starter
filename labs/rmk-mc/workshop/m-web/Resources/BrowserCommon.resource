*** Settings ***
Resource    lib-Browser.resource


*** Keywords ***
Browser Init
    [Documentation]    Start one browser for the suite. Use this keyword as Suite Setup.
    ...    The browser window is visible.
    ...    If the environment variable ROBOTMK_HEADLESS_HOST is "true", the browser runs headless.
    New Browser    chromium    headless=%{ROBOTMK_HEADLESS_HOST=false}

Session Init
    [Documentation]    Open a new context and a new page with the URL. Use this keyword as Test Setup.
    ...    Each test starts with a new context: no cookies and no storage from other tests.
    [Arguments]    ${url}
    New Context    locale=en-US
    New Page    ${url}
