*** Settings ***
Library     SeleniumLibrary
Resource    ../../locators/ixigo_navigation_locators.robot
Resource    ../../resource/pages/ixigo_login_page.robot

*** Variables ***
${BROWSER}    chrome

*** Keywords ***
Launch Browser
    Open Browser    https://www.ixigo.com/    ${BROWSER}
    Maximize Browser Window
    Close Image Popup
    Open Login Popup
    Enter Phone Number    ${PHONE_INPUT}
    Click Continue Button
    Wait For OTP Entry
    Wait Until Element Is Visible    ${FLIGHTS_TAB}    20s

Open Flights Page
    Close Image Popup
    Wait Until Element Is Visible    ${FLIGHTS_TAB}    15s
    Click Element    ${FLIGHTS_TAB}

Open Hotels Page
    Wait Until Element Is Visible    ${HOTELS_TAB}    15s
    Click Element    ${HOTELS_TAB}

Open Trains Page
    Wait Until Element Is Visible    ${TRAINS_TAB}    15s
    Click Element    ${TRAINS_TAB}

Open Buses Page
    Wait Until Element Is Visible    ${BUSES_TAB}    15s
    Click Element    ${BUSES_TAB}



Verify Flights Page
    Location Should Contain    flights

Verify Hotels Page
    Location Should Contain    hotels

Verify Trains Page
    Location Should Contain    trains

Verify Buses Page
    Location Should Contain    buses

