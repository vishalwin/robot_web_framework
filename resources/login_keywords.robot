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
  Wait Until Page Contains Element  xpath=//span[text()='Products']  10s
            Page Should Contain  Products
  Close Browser
Logout From Application
  Click Element  id:react-burger-menu-btn Wait Until Element Is Visible id:logout_sidebar_link  10s
  Click Element  id:logout_sidebar_link
Verify Login Page
  Wait Until Element Is Visible  id:login-button 10s


