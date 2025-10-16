*** Settings ***
Resource    ../resources/web_ui/common.robot
Resource    ../resources/web_ui/home.robot
Resource    ../resources/api/common.robot
Library    String

Test Setup    Open Web Site
Test Teardown    Close Browser

*** Test Cases ***

CAT-001
    [Documentation]    Verify the list defaults to a specific category (e.g., "Popular") and that all displayed items match the expected sort order for that category.
    [Tags]    Smoke    High

    Verify Homepage Shows Default Content
    ${param_test}    Create Dictionary    page=1    api_key=${API_KEY}
    ${response}    API Get Popular Of Movie Type    base_url=${API_URL}    params=${param_test}
    ${total_page}    Get From Dictionary    dictionary=${response}    key=total_pages
    Wait Until Page Contains    ${total_page}

CAT-002
    [Documentation]    Click "Trending." Verify the URL changes (if applicable) and the total display show correct.
    [Tags]        Smoke    High
    
    ${param_test}    Create Dictionary    page=1    api_key=${API_KEY}
    ${response}    API Get Trend Of Movie Type    base_url=${API_URL}    params=${param_test}
    ${total_page}    Get From Dictionary    dictionary=${response}    key=total_pages
    Click Trend Top Menu
    ${url} =    Get Location
    Should Contain    ${url}     ${BASE_URL}/trend
    Wait Until Page Contains    ${total_page}

TITLE-03
    [Documentation]    Search for a random string that is highly unlikely to match any content (e.g., "XYZ12345"). Verify a "No Results Found" message is displayed.
    [Tags]    Smoke    High

    ${random_query}=    Generate Random String    8
    Perform Search    keyword=${random_query}
    Wait Until Page Contains    No results found.

TYPE-03
    [Documentation]    Select "TV Shows," then search for a Movie title. Verify "No Results Found" (and vice-versa).
    [Tags]    Medium
    
    Verify Homepage Shows Default Content
    Perform Search    keyword=The Conjuring: Last Rites
    Wait Until Page Contains    The Conjuring: Last Rites
    Change Discover Options Type    type=TV Shows
    Perform Search    keyword=The Conjuring: Last Rites
    Wait Until Page Contains    No results found.