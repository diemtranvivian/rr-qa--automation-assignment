*** Settings ***
Library    RequestsLibrary
Library    Collections

*** Keywords ***
API Get Request
    [Documentation]    Get API
    [Arguments]    ${base_url}    ${endpoint}=    ${params}=${None}
    
    ${full_url}    Set Variable    ${base_url}${endpoint}
    Create Session    api_session    ${base_url}
    ${headers}    Create Dictionary    Content-Type=application/json
    ${params_dict}    Create Dictionary
    Run Keyword If    ${params} != ${NONE}    Copy Dictionary    ${params}    ${params_dict}
    ${response}    GET On Session    api_session    ${endpoint}    headers=${headers}    params=${params}
    RETURN    ${response.json()}

API Get Popular Of Movie Type
    [Documentation]    Get popular of movive type
    [Arguments]    ${base_url}    ${params}=${None}

    ${respone}    API Get Request    base_url=${base_url}    endpoint=/movie/popular    params=${params}
    RETURN    ${respone}

API Get Trend Of Movie Type
    [Documentation]    Get trend of movive type
    [Arguments]    ${base_url}    ${params}=${None}

    ${respone}    API Get Request    base_url=${base_url}    endpoint=trending/movie/week    params=${params}
    RETURN    ${respone}
    
    