*** Settings ***
Documentation    Solution: send the browser traffic through a proxy.
...    Run this suite with the profile "proxy" (see robot.toml in the folder m-web).
Resource        ../../../Resources/lib-Browser.resource
Resource        ../../../c-advanced/l-proxy/selectors.resource

Suite Setup     Browser Init With Proxy


*** Variables ***
# The profile "proxy" in robot.toml sets these variables.
${PROXY_SERVER}     ${EMPTY}
${PROXY_USER}       ${EMPTY}
${PROXY_PASSWORD}   ${EMPTY}


*** Test Cases ***
Page Comes From The Proxy
    [Documentation]    The host proxy.robotmk.test is not in DNS.
    ...    Only the course proxy can send this page.
    New Context
    New Page    http://proxy.robotmk.test
    Get Text    ${SEL_HEADLINE}    ==    Hello from your local proxy

Shop Through The Proxy
    [Documentation]    A real website. The proxy forwards the requests to the internet.
    # The proxy reads HTTPS traffic and signs the pages with its own certificate.
    # The browser does not know this certificate. Accept it for this context.
    New Context    ignoreHTTPSErrors=True
    New Page    https://shop.polymer-project.org
    Get Title    ==    Home - SHOP


*** Keywords ***
Browser Init With Proxy
    [Documentation]    Start one browser for the suite. Use this keyword as Suite Setup.
    VAR    &{proxy}    server=${PROXY_SERVER}    username=${PROXY_USER}    password=${PROXY_PASSWORD}
    New Browser    chromium    headless=%{ROBOTMK_HEADLESS_HOST=false}    proxy=${proxy}
