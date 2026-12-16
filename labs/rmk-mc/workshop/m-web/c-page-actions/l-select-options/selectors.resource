*** Settings ***
Documentation    Selectors for the exercise in this folder (https://sampleapp.tricentis.com/101/app.php).
...              All selectors are on the tab "Enter Vehicle Data".


*** Variables ***
# Dropdown list "Make".
${SEL_MAKE}                         id=make
# Dropdown list "Model".
${SEL_MODEL}                        id=model
# Text field "Cylinder Capacity [ccm]".
${SEL_CYLINDER_CAPACITY}            id=cylindercapacity
# Text field "Engine Performance [kW]".
${SEL_ENGINE_PERFORMANCE}           id=engineperformance
# Text field "Date of Manufacture".
${SEL_DATE_OF_MANUFACTURE}          id=dateofmanufacture
# Dropdown list "Number of Seats".
${SEL_NUMBER_OF_SEATS}              id=numberofseats
# Option "No" of "Right Hand Drive". This is not a real radio group.
${SEL_RIGHT_HAND_DRIVE_NO}          //label[text()='Right Hand Drive']/following-sibling::p/label[text()='No']
# Dropdown list "Number of Seats" for a motorcycle.
${SEL_NUMBER_OF_SEATS_MOTORCYCLE}   id=numberofseatsmotorcycle
# Dropdown list "Fuel Type".
${SEL_FUEL}                         id=fuel
# Text field "List Price [$]".
${SEL_LIST_PRICE}                   id=listprice
# Text field "Annual Mileage [mi]".
${SEL_ANNUAL_MILEAGE}               id=annualmileage
