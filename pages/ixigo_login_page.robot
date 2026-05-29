*** Settings ***
Library    SeleniumLibrary
Resource   ../../locators/ixigo_login_locators.robot

*** Variables ***
${BROWSER}    chrome

*** Keywords ***
Open Ixigo Home Page
    Open Browser    ${IXIGO_URL}    ${BROWSER}
    Maximize Browser Window
    Set Selenium Timeout    20s

Close Image Popup
    [Documentation]    Close ixigo iframe popup if present
    ${popup_present}=    Run Keyword And Return Status
    ...    Wait Until Element Is Visible    xpath=(//iframe[contains(@id,'wiz-iframe')])[1]    8s

    IF    ${popup_present}
        Select Frame    xpath=(//iframe[contains(@id,'wiz-iframe')])[1]
        ${close_visible}=    Run Keyword And Return Status
        ...    Wait Until Element Is Visible    xpath=//*[@id='closeButton' or @aria-label='Close']    5s
        IF    ${close_visible}
            Click Element    xpath=//*[@id='closeButton' or @aria-label='Close']
        ELSE
            Execute JavaScript    const btn=document.querySelector('#closeButton,[aria-label="Close"],button[title="Close"]'); if(btn){btn.click();}
        END
        Unselect Frame
    END

    # Some deployments keep the iframe attached and intercept clicks; hide it as a fallback.
    Run Keyword And Ignore Error
    ...    Execute JavaScript
    ...    document.querySelectorAll("iframe[id*='wiz-iframe'], iframe#wiz-iframe-intent, #wiz-iframe-intent").forEach((f)=>{f.style.display='none';f.style.visibility='hidden';f.remove?.();});

    Run Keyword And Ignore Error
    ...    Execute JavaScript
    ...    document.querySelectorAll("#intentPreview, [id*='intentPreview']").forEach((e)=>{e.style.display='none';e.style.visibility='hidden';});

Open Login Popup
    Wait Until Keyword Succeeds    15s    2s    Click Login Button With Popup Handling

Click Login Button With Popup Handling
    Close Image Popup
    Wait Until Element Is Visible    ${LOGIN_SIGNUP_BUTTON}    20s
    Click Element    ${LOGIN_SIGNUP_BUTTON}

Enter Phone Number
    [Arguments]    ${phone_number}
    Wait Until Element Is Visible    ${PHONE_INPUT}    20s
    Clear Element Text    ${PHONE_INPUT}
    Input Text    ${PHONE_INPUT}    ${phone_number}

Click Continue Button
    Wait Until Element Is Visible    ${CONTINUE_BUTTON}    20s
    Click Element    ${CONTINUE_BUTTON}

Wait For OTP Entry
    Sleep    10s


