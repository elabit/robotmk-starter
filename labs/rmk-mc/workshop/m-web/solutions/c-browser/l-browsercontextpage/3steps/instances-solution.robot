*** Settings ***
# Import the Browser library.
Library         Browser
# Start one Chromium browser for the suite. The browser window is visible.
Suite Setup     New Browser    ${BROWSER}    headless=%{ROBOTMK_HEADLESS_HOST=false}


*** Variables ***
${BROWSER}      chromium


*** Test Cases ***
Open RobotFramework Page
    # Open a new context with a fixed window size and a fixed locale.
    New Context    viewport={"width": 800, "height": 600}    locale=en-US
    # Open the Robot Framework page.
    New Page    url=https://robotframework.org

Open Two Pages with different Geolocations
    # Merching (Germany)
    New Context    geolocation={"longitude": 10.986376, "latitude": 48.244901 }    permissions=["geolocation"]
    New Page    url=https://browserleaks.com/geo
    # Atlanta (USA)
    New Context    geolocation={"longitude": -84.365348, "latitude": 33.772321 }    permissions=["geolocation"]
    New Page    url=https://browserleaks.com/geo
    No Operation

Open Two Youtube Pages in different languages
    # German
    New Context    locale=de
    New Page    url=https://youtube.com
    # Spanish
    New Context    locale=es
    New Page    url=https://youtube.com
    No Operation


# ------------------------------
# More examples. Each test starts its own browser.

Open RobotFramework Page In Firefox
    # Start a new Firefox browser. The browser window is visible.
    New Browser    browser=firefox    headless=%{ROBOTMK_HEADLESS_HOST=false}
    New Context    viewport={"width": 800, "height": 600}    locale=en-US
    New Page    url=https://robotframework.org

Open RobotFramework Page With Open Browser
    # "Open Browser" starts browser, context and page in one step. Use it only for debugging.
    Open Browser    url=https://robotframework.org    headless=%{ROBOTMK_HEADLESS_HOST=false}

Open RobotFramework Page In A Maximized Window
    # Start Chromium with a maximized window.
    New Browser    browser=chromium    headless=%{ROBOTMK_HEADLESS_HOST=false}    args=['--start-maximized']
    # viewport=${None}: the page uses the size of the window.
    New Context    viewport=${None}    locale=en-US
    New Page    url=https://robotframework.org
