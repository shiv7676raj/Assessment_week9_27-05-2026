*** Settings ***
Resource    ../resource/pages/ixigo_flight_search.robot
Resource    ../resource/pages/ixigo_booking_flight_page.robot
Resource    ../resource/pages/ixigo_navigation_page.robot

Test Teardown    Close Browser

*** Test Cases ***

FTC_010 Book One Way Flight
    [Documentation]    Search and book one-way domestic flight
    [Tags]    booking    domestic

    Launch Browser

    Click One Way Button

    Enter From City    Delhi

    Enter To City    Mumbai

    Select Departure Date For One Way
    ...    10
    ...    June
    ...    2026

    Select Travellers And Class
    ...    adults=1
    ...    children=0
    ...    infants=0
    ...    travel_class=Economy

    Click Search Button
    Sleep    15s

    Wait Until Element Is Visible    ${FIRST_SELECT_BUTTON}    10s

    Select First Flight

    Enter Passenger Details
    ...    John Doe
    ...    john.doe@example.com
    ...    9876543210

    Click Proceed To Payment

    Verify Payment Page Loaded

    Log To Console
    ...    Flight booking flow completed successfully