*** Settings ***
Documentation    Selectors for the exercise in this folder (https://todomvc.com/examples/vue/dist/#/).


*** Variables ***
# Input field for a new todo. The placeholder text is "What needs to be done?".
${SEL_TODO_INPUT_CSS}           input[placeholder='What needs to be done?']
${SEL_TODO_INPUT_XPATH}         //input[@placeholder='What needs to be done?']

# Headline "todos" (<h1>).
${SEL_HEADLINE_CSS}             h1
${SEL_HEADLINE_XPATH}           //h1

# White area on the left side (<aside class="learn">).
${SEL_LEARN_AREA_CSS}           aside.learn
${SEL_LEARN_AREA_XPATH}         //aside[@class='learn']
