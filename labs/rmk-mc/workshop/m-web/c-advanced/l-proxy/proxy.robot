*** Settings ***
Documentation    Send the browser traffic through a proxy.
...    Run this suite with the profile "proxy" (see robot.toml in the folder m-web).
...    The profile starts a local proxy before the run and stops it after the run.
Resource        ../../Resources/lib-Browser.resource
# The file selectors.resource contains the selectors for this exercise.
Resource        selectors.resource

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
    # -> The proxy reads HTTPS traffic. Tell the context to accept the certificate of the proxy.
    New Context
    New Page    https://shop.polymer-project.org
    Get Title    ==    Home - SHOP


*** Keywords ***
Browser Init With Proxy
    [Documentation]    Start one browser for the suite. Use this keyword as Suite Setup.
    # -> Make a dictionary ${proxy} with the keys server, username and password.
    #    Use the variables ${PROXY_SERVER}, ${PROXY_USER} and ${PROXY_PASSWORD}.
    # -> Give the dictionary to New Browser with the argument proxy.
    New Browser    chromium    headless=%{ROBOTMK_HEADLESS_HOST=false}
