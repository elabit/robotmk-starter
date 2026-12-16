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
    New Context    viewport={"width": 800, "height": 600}    locale=en-US    # 🔴 Set a breakpoint here.
    # Open the Robot Framework page.
    New Page    url=https://robotframework.org

Open Two Pages with different Geolocations
    # Merching (Germany)
    New Context    geolocation={"longitude": 10.986376, "latitude": 48.244901 }    permissions=["geolocation"]    # 🔴 Set a breakpoint here.
    New Page    url=https://browserleaks.com/geo
    # Atlanta (USA)
    New Context    geolocation={"longitude": -84.365348, "latitude": 33.772321 }    permissions=["geolocation"]
    New Page    url=https://browserleaks.com/geo
    No Operation

Open Two Youtube Pages in different languages
    # German
    New Context    locale=de    # 🔴 Set a breakpoint here.
    New Page    url=https://youtube.com
    # Spanish
    New Context    locale=es
    New Page    url=https://youtube.com
    No Operation
