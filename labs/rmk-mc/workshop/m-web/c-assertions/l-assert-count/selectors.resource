*** Settings ***
Documentation    Selectors for the exercises in this folder (https://ginandjuice.shop/catalog).


*** Variables ***
# Product tiles in the product list of the catalog page.
# The list shows only the products of the selected category.
${SEL_PRODUCT_TILES}        //section[@class='container-list-tiles']/a[starts-with(@href, '/catalog/product')]

# Category filter button "Books" above the product list.
${SEL_CATEGORY_BOOKS}       "Books"

# Category filter buttons: the selector is the category name in double quotes.
# In a keyword with the argument ${category}, use: "${category}"
