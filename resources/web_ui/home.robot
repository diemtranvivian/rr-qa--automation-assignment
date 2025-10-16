*** Settings ***
Library        SeleniumLibrary
Library        String
Resource       ../../data/common.robot
Resource       ../../locations/home.robot

*** Keywords ***

Click Popular Top Menu
    [Documentation]    CLick popular top menu

    Wait Until Element Is Visible    locator=${POPULAR_TOP_MENU}    timeout=${WAIT_ELEMENT}
    Click Element    locator=${POPULAR_TOP_MENU}

Click Trend Top Menu
    [Documentation]    CLick trend top menu

    Wait Until Element Is Visible    locator=${TREND_TOP_MENU}    timeout=${WAIT_ELEMENT}
    Click Element    locator=${TREND_TOP_MENU}

Click Newest Top Menu
    [Documentation]    CLick newest top menu

    Wait Until Element Is Visible    locator=${NEWEST_TOP_MENU}    timeout=${WAIT_ELEMENT}
    Click Element    locator=${NEWEST_TOP_MENU}

Click Top Rate Top Menu
    [Documentation]    CLick top rate top menu

    Wait Until Element Is Visible    locator=${TOP_RATE_TOP_MENU}    timeout=${WAIT_ELEMENT}
    Click Element    locator=${TOP_RATE_TOP_MENU}

Perform Search
    [Documentation]    Perform search 
    [Arguments]    ${keyword}

    Wait Until Element Is Visible    locator=${SEARCH_TOP_MENU}    timeout=${WAIT_ELEMENT}
    Clear Element Text    locator=${SEARCH_TOP_MENU}
    Input Text    locator=${SEARCH_TOP_MENU}    text=${keyword}

Change Discover Options Type
    [Documentation]    Change discover options type
    [Arguments]    ${type}

    Click Element    locator=${TYPE_FILTER_SELECT}
    ${ele_select}=    Format String    ${ELEMENT_TXT}    ${type}
    Click Element    ${ele_select}

Verify Homepage Shows Default Content
    [Documentation]    Verify Homepage Shows Default Content

    ${url} =    Get Location    # Browser API: Get current URL
    Should Contain    ${url}     ${BASE_URL}/popular
    Wait Until Element Is Visible    locator=${POPULAR_TOP_MENU}    timeout=${WAIT_ELEMENT}
    Wait Until Element Is Visible    locator=${TREND_TOP_MENU}    timeout=${WAIT_ELEMENT}
    Wait Until Element Is Visible    locator=${NEWEST_TOP_MENU}    timeout=${WAIT_ELEMENT}
    Wait Until Element Is Visible    locator=${TOP_RATE_TOP_MENU}    timeout=${WAIT_ELEMENT}
    Wait Until Element Is Visible    locator=${SEARCH_TOP_MENU}    timeout=${WAIT_ELEMENT}
    Wait Until Page Contains    text=Movie
    Wait Until Page Contains    text=Select...
    Wait Until Page Contains    1900
    Wait Until Page Contains    2024