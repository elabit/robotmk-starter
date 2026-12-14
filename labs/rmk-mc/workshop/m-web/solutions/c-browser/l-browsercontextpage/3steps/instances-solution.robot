*** Settings ***
# Import the Browser Library
Library  Browser

*** Test Cases ***

Open RobotFramework Page
    # Create a new Firefox instance with visible UI
    New Browser  browser=firefox  headless=%{ROBOTMK_HEADLESS_HOST=false}
    # Create a new Context with dimensions and a fixed locale
    New Context  viewport={"width": 800, "height": 600}  locale=en-US
    # Open the RF page
    New Page    url=https://robotframework.org

Open Robot Framework Page II
    Open Browser  url=https://robotframework.org  headless=%{ROBOTMK_HEADLESS_HOST=false}


Open RobotFramework Page III
    # Create a new Firefox instance with visible UI
    New Browser  browser=chromium  headless=%{ROBOTMK_HEADLESS_HOST=false}  args=['--start-maximized']
    # Create a new Context with dimensions and a fixed locale
    New Context  viewport=${None}  locale=en-US
    # Open the RF page
    New Page    url=https://robotframework.org
