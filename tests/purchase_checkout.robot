*** Settings ***

Resource    ../resources/login_keywords.robot
Resource    ../resources/purchase_checkout_keywords.robot


*** Test Cases ***
Complete Checkout Flow
    Open SauceDemo Website
    Enter Username and Pasword
    Click Login Button
    Verify Product Page

    Add Backpack To Cart
    Open Shopping Cart
    Verify Cart Contains Backpack

    Start Checkout
    Enter Checkout Information
    Continue Checkout
    Verify Checkout Overview
    Finish Checkout
    Verify Order Success

    Close Browser
