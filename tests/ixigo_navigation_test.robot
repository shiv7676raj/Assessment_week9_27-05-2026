*** Settings ***
Resource    ../resource/pages/ixigo_navigation_page.robot
Test Teardown    Close Browser

*** Test Cases ***
TC-F001: Verify Clicking Each Top Navigation Tab Redirects to the Correct Page
    [Documentation]    Open homepage, click each top navigation tab and verify each redirects to its expected sub-page. After each click, navigate back to homepage.
    [Tags]    Navigation    Redirects    TC-F001
    Launch Browser

    Open Flights Page
    Sleep    3s
    Verify Flights Page


    Open Hotels Page
    Sleep    3s
    Verify Hotels Page

    Open Trains Page
    Sleep    3s
    Verify Trains Page

    Open Buses Page
    Sleep    3s
    Verify Buses Page

