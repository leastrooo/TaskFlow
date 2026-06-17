*** Settings ***
Library    SeleniumLibrary

Suite Setup       Open Browser    http://localhost:3000/login.html    chrome
Suite Teardown    Close Browser

*** Variables ***
${URL}    http://localhost:3000/login.html

*** Test Cases ***
CT01 - Deve validar email obrigatorio
    Go To    ${URL}
    Click Button    id=btnEntrar
    Element Text Should Be    id=mensagem    Email obrigatorio

CT02 - Deve validar email invalido
    Go To    ${URL}
    Input Text    id=email    usuarioemail.com
    Input Password    id=senha    12345678
    Click Button    id=btnEntrar
    Element Text Should Be    id=mensagem    Email invalido

CT03 - Deve validar senha obrigatoria
    Go To    ${URL}
    Input Text    id=email    usuario@email.com
    Click Button    id=btnEntrar
    Element Text Should Be    id=mensagem    Senha obrigatoria

CT04 - Deve validar credenciais invalidas
    Go To    ${URL}
    Input Text    id=email    usuario@email.com
    Input Password    id=senha    senhaerrada
    Click Button    id=btnEntrar
    Element Text Should Be    id=mensagem    Credenciais invalidas

CT05 - Deve realizar login com dados validos
    Go To    ${URL}
    Input Text    id=email    usuario@email.com
    Input Password    id=senha    12345678
    Click Button    id=btnEntrar
    Element Text Should Be    id=mensagem    Login realizado com sucesso