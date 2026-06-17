# TaskFlow — Como executar os testes

## Estrutura do projeto

```
taskflow/
├── api/
│   ├── app.py            # API Flask (Python)
│   └── requirements.txt
├── frontend/
│   ├── login.html        # Tela de login
│   └── tarefas_nova.html # Tela de criação de tarefa
└── tests/
    ├── login.robot
    └── criar_tarefa.robot
```

---

## Pré-requisitos

- Python 3.8+
- Google Chrome instalado
- ChromeDriver compatível com sua versão do Chrome

---

## Passo 1 — Instalar dependências Python

```bash
pip install flask flask-cors robotframework robotframework-seleniumlibrary
```

---

## Passo 2 — Instalar ChromeDriver

Baixe em: https://chromedriver.chromium.org/downloads  
Coloque o `chromedriver` no PATH do sistema ou na raiz do projeto.

---

## Passo 3 — Subir a API

Em um terminal, dentro da pasta `api/`:

```bash
python app.py
```

A API ficará disponível em `http://localhost:8080`.

---

## Passo 4 — Subir o servidor do frontend

Em outro terminal, dentro da pasta `frontend/`:

```bash
python -m http.server 3000
```

A interface ficará disponível em:
- Login: http://localhost:3000/login.html
- Nova tarefa: http://localhost:3000/tarefas_nova.html

---

## Passo 5 — Executar os testes de interface

Em outro terminal, dentro da pasta `tests/`:

```bash
robot login.robot
robot criar_tarefa.robot
```

Os arquivos `report.html`, `log.html` e `output.xml` serão gerados automaticamente na pasta `tests/`.

---

## Passo 6 — Testar a API com Postman

Importe as requisições manualmente no Postman:

### POST /tarefas
- URL: `http://localhost:8080/tarefas`
- Method: POST
- Header: `Content-Type: application/json`
- Body (CT01 — válido):
```json
{
  "titulo": "Estudar Robot Framework",
  "descricao": "Revisar a documentação oficial",
  "prioridade": "alta"
}
```

### PATCH /tarefas/{id}/status
- Use o `idTarefa` retornado pelo POST acima
- URL: `http://localhost:8080/tarefas/{idTarefa}/status`
- Method: PATCH
- Header: `Content-Type: application/json`
- Body:
```json
{ "status": "concluida" }
```

Tire prints das respostas para usar como evidência nos relatórios.
