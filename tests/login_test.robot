*** Settings ***
Library    SeleniumLibrary
Resource   ../resources/login_keywords.robot

*** Test Cases ***
Valid Login To SauceDemo
    Open SauceDemo Website
    Enter Username and Pasword
    Click Login Button
    Verify Product Page
    Close Browser


Logout From SauceDemo
   Open SauceDemo Website
   Enter Username and Pasword
   Click Login Button
   Verify Product Page
   Logout From Application
   Verify Login Page
   Close Browser

