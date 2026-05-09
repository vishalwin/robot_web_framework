*** Settings ***
Library    SeleniumLibrary

*** Keywords ***
Add Backpack To Cart  Click Button  id:add-to-cart-sauce-labs-backpack
Open Shopping Cart    Click Element  class:shopping_cart_link
Verify Cart Contains Backpack  Wait Until Page Contains  Sauce labs backpack 10s
Start Checkout   Click Button  id:checkout
Enter Checkout Information   Input Text   id=first-name  Vishal 
   Input Text   id=last-name  Gupta
   Input Text   id=postal-code  132103
Continue Checkout  Click Button  id=continue
Verify Checkout Overview   Wait Until Page Contains  Overview  10s
Finish Checkout  Click Button  id=finish
Verify Order Success   Wait Until Page Contains  Thank you for your order!    10s 


