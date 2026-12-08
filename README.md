# Pré-requisitos

1. Python
2. Jupyter Notebook
3. `ipykernel` (caso deseje executar os códigos no VS Code)
4. Ter um banco de dados definido e executando no PostgreSQL

# Passo a passo

1. Acesse [https://github.com/Nycolas6002/conexao-bd/tree/main](https://github.com/Nycolas6002/conexao-bd/tree/main) e faça um *fork* do repositório no seu próprio GitHub.
2. Use o `git` e faça um clone local na sua máquina do repositório que você adicionou ao seu GitHub.
3. Abra o repositório em algum editor de código (exemplo: VS Code).
4. Acesse a pasta `python`.
5. Execute no terminal:

   Se estiver usando Linux, macOS ou WSL:

   ```bash
   python3 -m venv venv
   source venv/bin/activate
   ```

   Se estiver usando Windows:

   ```powershell
   python -m venv venv
   venv\Scripts\activate
   ```

6. Verifique se o conteúdo do arquivo `requirements.txt` é:

   ```txt
   pandas
   sqlalchemy
   psycopg2-binary
   panel
   python-dotenv
   nbconvert
   matplotlib
   psycopg[binary]
   ```

7. Execute:

   ```bash
   pip install -r requirements.txt
   ```

## Conectando com o BD

1. Crie um arquivo `.env` e insira as credenciais do seu banco de dados:

   ```env
   DB_HOST=localhost
   DB_NAME=fbd-conexao
   DB_USER=postgres
   DB_PASS=root
   ```

   > Ajuste `DB_NAME` e `DB_PASS` conforme o nome e a senha do seu banco de dados local.

2. Garanta que o `.env` esteja no arquivo `.gitignore`, para que suas credenciais não sejam expostas ao subir para o GitHub.

> **Nota:** Este trecho é responsável por usar as variáveis de ambiente definidas e realizar a conexão direta com o banco de dados.

![Estabelecendo conexão com psycopg2](assets/con.png)

![Criando uma engine com SQLAlchemy](assets/cnx.png)

## Executando

```bash
panel serve CRUD-(nome).ipynb --autoreload --show
```

## Responsabilidades de cada integrante

| Nº | Tabela | Responsável | Arquivo |
| :--- | :--- | :--- | :--- |
| 1 | `organizacao` | Nycolas Ribeiro Oliveira | `CRUD-organizacao.ipynb` |
| 2 | `usuario` | Nycolas Ribeiro Oliveira | `CRUD-usuario.ipynb` |
| 3 | `adotante` | Nycolas Ribeiro Oliveira | `CRUD-adotante.ipynb` |
| 4 | `abrigo` | Nycolas Ribeiro Oliveira | `CRUD-abrigo.ipynb` |
| 5 | `animal` | Nycolas Ribeiro Oliveira | `CRUD-animal.ipynb` |
| 6 | `solicitacao_adocao` | Matheus de Sousa Mendes | `CRUD-solicitacao_adocao.ipynb` |
| 7 | `historico_solicitacao_adocao` | Matheus de Sousa Mendes | `CRUD-historico_solicitacao_adocao.ipynb` |
| 8 | `adocao` | Matheus de Sousa Mendes | `CRUD-adocao.ipynb` |
| 9 | `resgate` | Matheus de Sousa Mendes | `CRUD-resgate.ipynb` |
| 10 | `reencontro` | Matheus de Sousa Mendes | `CRUD-reencontro.ipynb` |
| 11 | `veterinario` | Moisés Aires Alencar | `CRUD-veterinario.ipynb` |
| 12 | `catalogo_saude` | Moisés Aires Alencar | `CRUD-catalogo_saude.ipynb` |
| 13 | `vacinacao` | Moisés Aires Alencar | `CRUD-vacinacao.ipynb` |
| 14 | `medicamento_administrado` | Moisés Aires Alencar | `CRUD-medicamento_administrado.ipynb` |
| 15 | `atendimento_veterinario` | Moisés Aires Alencar | `CRUD-atendimento_veterinario.ipynb` |
| 16 | `historico_situacao` | Yuri Fagundes da Silva | `CRUD-historico_situacao.ipynb` |
| 17 | `responsavel_temporario` | Yuri Fagundes da Silva | `CRUD-responsavel_temporario.ipynb` |
| 18 | `transferencia` | Yuri Fagundes da Silva | `CRUD-transferencia.ipynb` |
| 19 | `procedimento` | Yuri Fagundes da Silva | `CRUD-procedimento.ipynb` |
| 20 | `obito` | Yuri Fagundes da Silva | `CRUD-obito.ipynb` |
