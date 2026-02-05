*** Settings ***
Documentation    Pruebas E2E TCS
Library    SeleniumLibrary
##Library    Screenshot


*** Variables ***
${url}=    https://www.demoblaze.com/
${nav}=    chrome
${t}=    .2

*** Test Cases ***
Test case E2E
    [Documentation]    Caso de prueba End to End
    [Tags]    Test_uno

    Open Browser    ${url}    ${nav}
    Maximize Browser Window
    Sleep    ${t}

    ## Se valida si encuentra el titulo de la pagina y toma captura
    Title Should Be    STORE
    SeleniumLibrary.Capture Page Screenshot
    Sleep    ${t}
    Execute Javascript    window.scrollTo(0,300)
    Sleep    ${t}
    SeleniumLibrary.Capture Page Screenshot
    Sleep    ${t}

    ## Selecciona los productos
    Click Element    xpath=//a[text()='Samsung galaxy s6']
    Sleep    1
    Wait Until Element Is Visible    xpath=//a[text()='Add to cart']
    Sleep    1
    SeleniumLibrary.Capture Page Screenshot
    Sleep    1
    Click Element    xpath=//a[text()='Add to cart']
    Sleep    3
    ## Valida y muestra por log que el popup de Producto Añadido Salio y que se acepto
    ${alert_text}=    Handle Alert    accept    10s
    Log To Console    ================= ALERT APARECIÓ =================
    Log To Console    Texto del popup: ${alert_text}
    Log To Console    ==================================================

    Wait Until Element Is Visible    id=cartur    10s
    Click Element                    id=cartur
    Sleep    5
    SeleniumLibrary.Capture Page Screenshot
    Click Element                    xpath=//a[contains(text(),'Home')]
    Title Should Be    STORE
    SeleniumLibrary.Capture Page Screenshot
    Sleep    ${t}
    Execute Javascript    window.scrollTo(0,300)
    Sleep    ${t}
    Click Element                    xpath=//a[text()='Laptops']
    Sleep    ${t}
    Wait Until Element Is Visible    xpath=//a[text()='Sony vaio i5']    10s
    SeleniumLibrary.Capture Page Screenshot
    Sleep    ${t}
    Click Element                    xpath=//a[text()='Sony vaio i5']
    Sleep    ${t}
    Wait Until Element Is Visible    xpath=//a[text()='Add to cart']
    Sleep    1
    SeleniumLibrary.Capture Page Screenshot
    Sleep    1
    Click Element    xpath=//a[text()='Add to cart']
    Sleep    3
    ## Valida y muestra por log que el popup del segundo Producto Añadido Salio y que se acepto
    ${alert_text}=    Handle Alert    accept    10s
    Log To Console    ================= ALERT APARECIÓ DEL SEGUNDO PRODUCTO =================
    Log To Console    Texto del popup: ${alert_text}
    Log To Console    ==================================================
    

    ##Vamos al Carrito de Compras
    Wait Until Element Is Visible    id=cartur    10s
    Click Element                    id=cartur
    Sleep    4
    SeleniumLibrary.Capture Page Screenshot
    

    ##Completar compra
    Click Element                    xpath=//button[text()='Place Order']
    Sleep    ${t}
    Wait Until Element Is Visible    id=orderModal    10s
    SeleniumLibrary.Capture Page Screenshot
    Input Text    id=name       Jose Macas
    Input Text    id=country    Ecuador
    Input Text    id=city       Quito
    Input Text    id=card       123456789
    Input Text    id=month      12
    Input Text    id=year       2025

    SeleniumLibrary.Capture Page Screenshot

    ##Dar Ok a la información a la confirmación de compra
    Click Element    xpath=//button[text()='Purchase']
    
    Wait Until Element Is Visible    css=div.sweet-alert.showSweetAlert.visible    10s

    Wait Until Element Is Visible    css=div.sweet-alert.showSweetAlert.visible .confirm    10s
    Sleep    0.3s    
    SeleniumLibrary.Capture Page Screenshot
    Click Element                    css=div.sweet-alert.showSweetAlert.visible .confirm