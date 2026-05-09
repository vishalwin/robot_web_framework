*** Settings ***
Library    SeleniumLibrary
*** Variables ***
${URL}    https://www.saucedemo.com/

${USERNAME}    standard_user
${PASSWROD}    secret_sauce

*** Keywords ***
Open SauceDemo Website    
    Open Browser     ${URL}    Chrome
    Maximize Browser Window
Enter Username and Pasword
  Input Text  id:user-name   ${USERNAME}  
  Input Text  id:password    ${PASSWROD}
Click Login Button
  Click Button    id:login-button
Verify Product Page
  Wait Until Page Contains Element  xpath://span[text()='Products'] 10s Page Should Contain Products
  Close Browser


