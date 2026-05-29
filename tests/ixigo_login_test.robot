*** Settings ***
Resource    ../resource/pages/ixigo_login_page.robot
Test Teardown    Close Browser

*** Test Cases ***
Login To Ixigo With OTP Pause
    Open Ixigo Home Page
    Close Image Popup
    Open Login Popup
    Enter Phone Number    7505924092
    Click Continue Button
    Wait For OTP Entry
    Sleep    3s

