*** Settings ***
Library    SeleniumLibrary
Resource   ../resources/login_keywords.robot

*** Test Cases ***
Valid Login To SouceDemo
    Open SauceDemo Website
    Enter Username and Pasword
    Click Login Button
    Verify Product Page
    Close Browser
    



