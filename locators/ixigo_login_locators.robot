*** Variables ***
${IXIGO_URL}             https://www.ixigo.com/
${LOGIN_SIGNUP_BUTTON}   xpath=(//button[contains(.,'Log in') or contains(.,'Login') or contains(.,'Sign up') or contains(.,'Sign Up')] | //a[contains(.,'Log in') or contains(.,'Login') or contains(.,'Sign up') or contains(.,'Sign Up')])[1]
${PHONE_INPUT}           xpath=(//div[@role='dialog' or contains(@class,'modal') or contains(@class,'popup') or contains(@class,'drawer')]//input[@type='tel' or @inputmode='numeric' or @autocomplete='tel' or @name='mobile' or @name='phone' or @name='phoneNumber' or @id='mobile' or @id='phone' or contains(@placeholder,'mobile') or contains(@placeholder,'Mobile') or contains(@placeholder,'phone') or contains(@placeholder,'Phone')] | //input[@type='tel' or @inputmode='numeric' or @autocomplete='tel' or @name='mobile' or @name='phone' or @name='phoneNumber' or @id='mobile' or @id='phone' or contains(@placeholder,'mobile') or contains(@placeholder,'Mobile') or contains(@placeholder,'phone') or contains(@placeholder,'Phone')])[1]
${CONTINUE_BUTTON}       xpath=(//button[contains(.,'Continue') or contains(.,'continue')])[1]


