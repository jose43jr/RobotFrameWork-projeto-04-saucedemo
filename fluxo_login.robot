*** Settings ***
Library    Browser
Library    Collections
Library    String
Library    BuiltIn

*** Test Cases ***
Login Válido - Usuário Standard
    [Documentation]    Faz login no SauceDemo e valida que entrou na página de produtos.
    New Browser    chromium    headless=true
    New Page    https://www.saucedemo.com/

    # Digita o usuário
    Fill Text    id=user-name    standard_user

    # Digita a senha
    Fill Text    id=password     secret_sauce

    # Clica no botão de login
    Click        id=login-button

    # Espera até que a URL contenha "inventory.html" (login bem sucedido)
    Wait Until Keyword Succeeds    5s    500ms    URL Deve Conter Inventory

    # Valida se o título "Products" está visível
    ${titulo}=    Get Text    css=.title
    Should Be Equal    ${titulo}    Products

    Close Browser


*** Keywords ***
URL Deve Conter Inventory
    ${url_atual}=    Get Url
    Should Contain    ${url_atual}    inventory.html
