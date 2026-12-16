*** Settings ***
Documentation    Selectors for the exercise in this folder (https://ginandjuice.shop/).


*** Variables ***
# Second product tile in the product list on the start page.
${SEL_SECOND_PRODUCT}       (//section[@class='container-list-tiles']/a[starts-with(@href, '/catalog/product')])[2]

# Copyright text in the page footer.
${SEL_COPYRIGHT}            .footer-copyright
