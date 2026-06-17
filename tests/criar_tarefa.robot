*** Settings ***
Library    SeleniumLibrary

Suite Setup       Open Browser    http://localhost:3000/tarefas_nova.html    chrome
Suite Teardown    Close Browser

*** Variables ***
${URL}    http://localhost:3000/tarefas_nova.html

*** Test Cases ***
CT01 - Deve criar tarefa com dados validos
    Go To    ${URL}
    Input Text        id=titulo       Estudar Selenium
    Input Text        id=descricao    Revisar comandos
    Select From List By Label    id=prioridade    Alta
    Click Button      id=btnCriar
    Element Text Should Be    id=mensagem    Tarefa criada com sucesso

CT02 - Deve validar titulo obrigatorio
    Go To    ${URL}
    Select From List By Label    id=prioridade    Alta
    Click Button      id=btnCriar
    Element Text Should Be    id=mensagem    Titulo obrigatorio

CT03 - Deve validar prioridade obrigatoria
    Go To    ${URL}
    Input Text        id=titulo       Estudar Selenium
    Input Text        id=descricao    Revisar comandos
    Click Button      id=btnCriar
    Element Text Should Be    id=mensagem    Prioridade obrigatoria

CT04 - Deve validar titulo muito longo
    Go To    ${URL}
    Input Text        id=titulo       aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa
    Input Text        id=descricao    Qualquer
    Select From List By Label    id=prioridade    Media
    Click Button      id=btnCriar
    Element Text Should Be    id=mensagem    Titulo muito longo