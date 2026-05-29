*** Settings ***
Library    SeleniumLibrary
Library    DateTime
Resource   ../../locators/ixigo_flight_locators.robot

*** Variables ***
${WAIT_TIMEOUT}    10s
${SLEEP_SHORT}    1s
${SLEEP_MEDIUM}    2s
${SLEEP_LONG}    5s

*** Keywords ***
Click One Way Button
    [Documentation]    Click the One Way button to select one-way flight search
    Wait Until Element Is Visible    ${ONE_WAY_BUTTON}    ${WAIT_TIMEOUT}
    Click Element    ${ONE_WAY_BUTTON}
    Sleep    ${SLEEP_SHORT}

Click Round Trip Button
    [Documentation]    Click the Round Trip button to select round-trip flight search
    Wait Until Element Is Visible    ${ROUND_TRIP_BUTTON}    ${WAIT_TIMEOUT}
    Click Element    ${ROUND_TRIP_BUTTON}
    Sleep    ${SLEEP_SHORT}

Enter From City
    [Documentation]    Enter the departure city in the From field
    [Arguments]    ${city}
    Wait Until Element Is Visible    ${FROM_FIELD}    ${WAIT_TIMEOUT}
    Click Element    ${FROM_FIELD}
    Clear Element Text    ${FROM_INPUT}
    Input Text    ${FROM_INPUT}    ${city}
    Select City Suggestion    ${city}
    Sleep    ${SLEEP_MEDIUM}

Enter To City
    [Documentation]    Enter the destination city in the To field
    [Arguments]    ${city}
    # Wait Until Element Is Visible    ${TO_FIELD}    ${WAIT_TIMEOUT}
    # Click Element    ${TO_FIELD}
    Clear Element Text    ${TO_INPUT}
    Input Text    ${TO_INPUT}    ${city}
    Select City Suggestion    ${city}
    Sleep    ${SLEEP_MEDIUM}

Select City Suggestion
    [Documentation]    Select a city/autocomplete option using stable selectors instead of page-position classes
    [Arguments]    ${city}
    Wait Until Keyword Succeeds    12s    1s
    ...    Click Element
    ...    xpath=(//li[@role='option']//*[contains(normalize-space(.),"${city}")] | //div[@role='option']//*[contains(normalize-space(.),"${city}")] | //div[contains(@class,'overflow') and contains(@class,'scroll')]//*[contains(normalize-space(.),"${city}")] | //li[@role='option'] | //div[@role='option'])[1]

Select Departure Date For One Way
    [Documentation]    Select the departure date from the dynamic calendar
    [Arguments]    ${day}    ${month}    ${year}
    Click Element    ${DEPARTURE_DATE_INPUT}
    
    ${target_month_year}=    Set Variable    ${month} ${year}
    ${month_visible}=    Run Keyword And Return Status
    ...    Element Should Be Visible    
    ...    xpath=//button[contains(@class,'react-calendar__navigation__label')][contains(normalize-space(.),"${target_month_year}")]

    WHILE    not ${month_visible}
        Click Element    ${NEXT_BUTTON}
        Sleep    ${SLEEP_SHORT}
        ${month_visible}=    Run Keyword And Return Status
        ...    Element Should Be Visible
        ...    xpath=//button[contains(@class,'react-calendar__navigation__label')][contains(normalize-space(.),"${target_month_year}")]
    END

    ${date_locator}=    Set Variable    
    ...    xpath=(//button[contains(@class,'react-calendar__tile') and not(contains(@class,'neighboringMonth'))][.//abbr[normalize-space(.)='${day}']])[1]

    Wait Until Element Is Visible    ${date_locator}    ${WAIT_TIMEOUT}
    Click Element    ${date_locator}
    Sleep    ${SLEEP_SHORT}

Select Departure Date For Round Trip
    [Documentation]    Select the departure date from the dynamic calendar
    [Arguments]    ${day}    ${month}    ${year}
    Click Element    ${DEPARTURE_DATE_INPUT}

    ${target_month_year}=    Set Variable    ${month} ${year}
    ${month_visible}=    Run Keyword And Return Status
    ...    Element Should Be Visible
    ...    xpath=//button[contains(@class,'react-calendar__navigation__label')][contains(normalize-space(.),"${target_month_year}")]

    WHILE    not ${month_visible}
        Click Element    ${NEXT_BUTTON}
        Sleep    ${SLEEP_SHORT}
        ${month_visible}=    Run Keyword And Return Status
        ...    Element Should Be Visible
        ...    xpath=//button[contains(@class,'react-calendar__navigation__label')][contains(normalize-space(.),"${target_month_year}")]
    END

    ${date_locator}=    Set Variable
    ...    xpath=(//button[contains(@class,'react-calendar__tile') and not(contains(@class,'neighboringMonth'))][.//abbr[normalize-space(.)='${day}']])[1]

    Wait Until Element Is Visible    ${date_locator}    ${WAIT_TIMEOUT}
    Click Element    ${date_locator}
    Sleep    ${SLEEP_SHORT}

Select Return Date
    [Documentation]    Select the departure date from the dynamic calendar
    [Arguments]    ${day}    ${month}    ${year}
    Click Element    ${RETURN_DATE_INPUT}
    
    ${target_month_year}=    Set Variable    ${month} ${year}
    ${month_visible}=    Run Keyword And Return Status
    ...    Element Should Be Visible    
    ...    xpath=//button[contains(@class,'react-calendar__navigation__label')][contains(normalize-space(.),"${target_month_year}")]

    WHILE    not ${month_visible}
        Click Element    ${NEXT_BUTTON}
        Sleep    ${SLEEP_SHORT}
        ${month_visible}=    Run Keyword And Return Status
        ...    Element Should Be Visible
        ...    xpath=//button[contains(@class,'react-calendar__navigation__label')][contains(normalize-space(.),"${target_month_year}")]
    END

    ${date_locator}=    Set Variable
    ...    xpath=(//button[contains(@class,'react-calendar__tile') and not(contains(@class,'neighboringMonth'))][.//abbr[normalize-space(.)='${day}']])[1]

    Wait Until Element Is Visible    ${date_locator}    ${WAIT_TIMEOUT}
    Click Element    ${date_locator}
    Sleep    ${SLEEP_SHORT}

Select Travellers And Class
    [Documentation]    Generic keyword to select adults, children, infants and class
    [Arguments]    ${adults}=1    ${children}=0    ${infants}=0    ${travel_class}=Economy

    Wait Until Element Is Visible    ${TRAVELLER_CLASS_BUTTON}    ${WAIT_TIMEOUT}
    Click Element    ${TRAVELLER_CLASS_BUTTON}

    Sleep    ${SLEEP_MEDIUM}

    # Select Adults
    Click Element
    ...    xpath=(//div[contains(@class,'justify-start')])[2]//button[@data-testid='${adults}']
    Sleep    ${SLEEP_SHORT}

    # Select Children
    Click Element
    ...    xpath=(//div[contains(@class,'justify-start')])[4]//button[@data-testid='${children}']
    Sleep    ${SLEEP_SHORT}

    # Select Infants
    Click Element
    ...    xpath=(//div[contains(@class,'justify-start')])[6]//button[@data-testid='${infants}']
    Sleep    ${SLEEP_SHORT}

    # Select Travel Class
    Click Element
    ...    xpath=//span[text()='${travel_class}']/parent::div
    Sleep    ${SLEEP_SHORT}

    Click Element    ${DONE_BUTTON}

Click Search Button
    [Documentation]    Click the Search button to initiate the flight search
    Wait Until Element Is Visible    ${SEARCH_BUTTON}    ${WAIT_TIMEOUT}
    Scroll Element Into View    ${SEARCH_BUTTON}
    ${clicked}=    Run Keyword And Return Status    Click Element    ${SEARCH_BUTTON}
    IF    not ${clicked}
        ${search_btn}=    Get WebElement    ${SEARCH_BUTTON}
        Execute JavaScript    arguments[0].click();    ARGUMENTS    ${search_btn}
    END
    Sleep    ${SLEEP_LONG}

