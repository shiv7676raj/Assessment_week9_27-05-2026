*** Settings ***
Library    SeleniumLibrary
Resource    ../../locators/ixigo_booking_flight_locators.robot

*** Variables ***
${WAIT_TIME}    20s

*** Keywords ***

Select First Flight
    [Documentation]    Select first available flight from search results

    Wait Until Element Is Visible
    ...    ${FIRST_FLIGHT_CARD}
    ...    ${WAIT_TIME}

    Scroll Element Into View
    ...    ${FIRST_FLIGHT_CARD}

    Sleep    2s

    Wait Until Keyword Succeeds    10s    1s    Click Element    ${FIRST_FLIGHT_CARD}
    Sleep    5s


Click Select Flight Button
    [Documentation]    Click Select/Book button

    Wait Until Element Is Visible
    ...    ${FIRST_SELECT_BUTTON}
    ...    ${WAIT_TIME}

    Scroll Element Into View
    ...    ${FIRST_SELECT_BUTTON}

    Sleep    2s

    Wait Until Keyword Succeeds    10s    1s    Click Element    ${FIRST_SELECT_BUTTON}
    
    Sleep    5s
    Click Element    xpath=//button[text()='Continue']


Enter Passenger Details
    [Arguments]
    ...    ${name}
    ...    ${email}
    ...    ${phone}

    Wait Until Element Is Visible
    ...    ${PASSENGER_NAME_INPUT}
    ...    ${WAIT_TIME}

    Input Text
    ...    ${PASSENGER_NAME_INPUT}
    ...    ${name}

    Sleep    1s

    Wait Until Element Is Visible
    ...    ${PASSENGER_EMAIL_INPUT}
    ...    ${WAIT_TIME}

    Input Text
    ...    ${PASSENGER_EMAIL_INPUT}
    ...    ${email}

    Sleep    1s

    Wait Until Element Is Visible
    ...    ${PASSENGER_PHONE_INPUT}
    ...    ${WAIT_TIME}

    Input Text
    ...    ${PASSENGER_PHONE_INPUT}
    ...    ${phone}

    Sleep    2s


Click Proceed To Payment
    [Documentation]    Continue to payment page

    Wait Until Element Is Visible
    ...    ${PROCEED_TO_PAYMENT_BUTTON}
    ...    ${WAIT_TIME}

    Scroll Element Into View
    ...    ${PROCEED_TO_PAYMENT_BUTTON}

    Sleep    2s

    Wait Until Keyword Succeeds    10s    1s    Click Element    ${PROCEED_TO_PAYMENT_BUTTON}

    Sleep    5s


Verify Payment Page Loaded
    [Documentation]    Verify payment page opened

    Wait Until Element Is Visible
    ...    ${PAYMENT_PAGE_ELEMENT}
    ...    20s

    Location Should Contain    payment
