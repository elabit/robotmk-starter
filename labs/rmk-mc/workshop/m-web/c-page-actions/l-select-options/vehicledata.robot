*** Settings ***
Resource        ../../Resources/BrowserCommon.resource
# The file selectors.resource contains the selectors for this exercise.
Resource        selectors.resource

Suite Setup     Browser Init
Test Setup      Session Init    ${URL}


*** Variables ***
${URL}      https://sampleapp.tricentis.com/101/app.php


*** Test Cases ***
Enter Vehicle Data
    # -> Select these options:
    #    Make: BMW                  (${SEL_MAKE})
    #    Model: Motorcycle          (${SEL_MODEL})
    #    Number of Seats: 2         (${SEL_NUMBER_OF_SEATS})
    No Operation    # 🔴 Set a breakpoint here.
    # -> BONUS: Fill the other fields. The selectors are in selectors.resource.
