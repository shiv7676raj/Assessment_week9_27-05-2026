*** Variables ***
${FIRST_FLIGHT_CARD}    xpath=(//button[text()='Book'])[1]
${FIRST_SELECT_BUTTON}    xpath=(//button[text()='Book'])[1]
${PASSENGER_NAME_INPUT}    xpath=(//input[@placeholder='Name' or contains(@placeholder,'Name') or @name='name' or @id='name' or contains(@aria-label,'Name')])[1]
${PASSENGER_EMAIL_INPUT}    xpath=(//input[@placeholder='Email' or contains(@placeholder,'Email') or @type='email' or @name='email' or @id='email' or contains(@aria-label,'Email')])[1]
${PASSENGER_PHONE_INPUT}    xpath=(//input[@placeholder='Phone' or contains(@placeholder,'Phone') or @type='tel' or @name='phone' or @id='phone' or contains(@aria-label,'Phone') or contains(@placeholder,'Mobile') or contains(@placeholder,'Mobile Number')])[1]
${PROCEED_TO_PAYMENT_BUTTON}    xpath=(//*[contains(text(),'Proceed') or contains(text(),'Continue')])[1]
${BOOK_NOW_BUTTON}    xpath=(//*[contains(text(),'Book')])[1]
${PAYMENT_PAGE_ELEMENT}    xpath=//*[contains(text(),'Payment') or contains(text(),'Checkout')]