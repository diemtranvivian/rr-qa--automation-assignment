*** Settings ***
Library        SeleniumLibrary
Library        OperatingSystem
Resource      ../../data/common.robot

*** Keywords ***

Open Web Site
    [Documentation]    Open web site 
    [Arguments]    ${url_test}=${BASE_URL}    ${browser_test}=${BROWSER}
   
    Open Browser    ${url_test}    ${browser_test}
    Maximize Browser Window
    Wait Until Page Contains    text=Previous    timeout=${WAIT_ELEMENT}
