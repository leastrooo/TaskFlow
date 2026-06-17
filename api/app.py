from flask import Flask, request, jsonify
from flask_cors import CORS
from datetime import datetime, timezone
import uuid

app = Flask(__name__)
CORS(app)

tarefas = {}

def agora():
    return datetime.now(timezone.utc).strftime("%Y-%m-%dT%H:%M:%SZ")

# ──────────────────────────────────────────
# POST /tarefas — Criar tarefa
# ──────────────────────────────────────────
@app.route("/tarefas", methods=["POST"])
def criar_tarefa():
    data = request.get_json()

    titulo = data.get("titulo", "")
    prioridades_validas = ["baixa", "media", "alta"]
    prioridade = data.get("prioridade", "")

    if not titulo or len(titulo) > 100:
        return jsonify({
            "status": "erro",
            "mensagem": "Título inválido",
            "codigoErro": "TITULO_INVALIDO",
            "timestamp": agora()
        }), 400

    if prioridade not in prioridades_validas:
        return jsonify({
            "status": "erro",
            "mensagem": "Prioridade inválida",
            "codigoErro": "PRIORIDADE_INVALIDA",
            "timestamp": agora()
        }), 400

    id_tarefa = str(uuid.uuid4())[:8]
    tarefas[id_tarefa] = {
        "idTarefa": id_tarefa,
        "titulo": titulo,
        "descricao": data.get("descricao", ""),
        "prioridade": prioridade,
        "status": "pendente",
        "dataCriacao": agora()
    }

    return jsonify({
        "status": "sucesso",
        "mensagem": "Tarefa criada com sucesso",
        "dados": tarefas[id_tarefa]
    }), 201


# ──────────────────────────────────────────
# PATCH /tarefas/<id>/status — Atualizar status
# ──────────────────────────────────────────
@app.route("/tarefas/<id_tarefa>/status", methods=["PATCH"])
def atualizar_status(id_tarefa):
    data = request.get_json()
    status_validos = ["pendente", "em_andamento", "concluida"]
    novo_status = data.get("status", "")

    if id_tarefa not in tarefas:
        return jsonify({
            "status": "erro",
            "mensagem": "Tarefa não encontrada",
            "codigoErro": "TAREFA_NAO_ENCONTRADA",
            "timestamp": agora()
        }), 404

    if novo_status not in status_validos:
        return jsonify({
            "status": "erro",
            "mensagem": "Status inválido",
            "codigoErro": "STATUS_INVALIDO",
            "timestamp": agora()
        }), 400

    tarefas[id_tarefa]["status"] = novo_status
    tarefas[id_tarefa]["dataAtualizacao"] = agora()

    return jsonify({
        "status": "sucesso",
        "mensagem": "Status atualizado",
        "dados": tarefas[id_tarefa]
    }), 200


if __name__ == "__main__":
    app.run(port=8080, debug=True)
