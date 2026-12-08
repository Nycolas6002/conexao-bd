# Pré-requisitos

1. Python
2. Jupyter Notebook
3. `ipykernel` (caso deseje executar os códigos no VS Code)
4. Ter um banco de dados definido e executando no PostgreSQL (com pgAdmin 4 instalado)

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

## Configurando e populando o banco de dados

Antes de executar os notebooks CRUD, é necessário criar o banco de dados, construir suas tabelas e inserir os dados iniciais.

Nesta etapa, será utilizado o **pgAdmin 4**, uma ferramenta gráfica para administrar bancos de dados PostgreSQL, disponível para Windows, Linux e macOS.

### 1. Acessando o PostgreSQL pelo pgAdmin

1. Abra o **pgAdmin 4**.
2. No painel esquerdo, expanda **Servers**.
3. Selecione o servidor PostgreSQL instalado na sua máquina.
4. Caso seja solicitado, informe a senha definida durante a instalação do PostgreSQL.

### 2. Criando o banco de dados

1. Clique com o botão direito em **Databases**.
2. Selecione **Create → Database**.
3. No campo **Database**, informe: `protecao_animal`.
4. Clique em **Save**.

### 3. Criando a estrutura do banco

1. No painel esquerdo, selecione o banco de dados `protecao_animal`.
2. Clique com o botão direito sobre ele e selecione **Query Tool**.
3. Abra o arquivo SQL responsável pela criação das tabelas (`estrutura.sql`).
4. Copie todo o conteúdo do arquivo e cole na janela do **Query Tool**.
5. Se o arquivo possuir a instrução `CREATE DATABASE protecao_animal;`, remova ou comente essa linha, pois o banco já foi criado anteriormente.
6. Execute o script clicando no botão **Execute** (ícone de raio) ou pressionando `F5`.
7. Verifique se a execução foi concluída sem erros.

### 4. Inserindo os dados iniciais

Após criar as tabelas, é necessário popular o banco com os dados iniciais.

1. Ainda no **Query Tool**, abra o arquivo SQL responsável pela inserção dos dados (`dados_iniciais.sql`).
2. Copie todo o conteúdo do arquivo e cole na janela do **Query Tool**.
3. Execute o script utilizando o botão **Execute** ou pressionando `F5`.
4. Verifique se a execução foi concluída sem erros.

> **Importante:** execute primeiro o script de estrutura e depois o script de inserção de dados. Os arquivos de inserção devem ser executados em um banco vazio para evitar duplicações ou conflitos com registros já existentes.

## Conectando com o BD

1. Crie um arquivo `.env` e insira as credenciais do seu banco de dados:

   ```env
   DB_HOST=localhost
   DB_NAME=protecao_animal
   DB_USER=postgres
   DB_PASS=root
   ```

   > Ajuste `DB_NAME`, `DB_USER` e `DB_PASS` conforme o nome, usuário e senha configurados no seu PostgreSQL local.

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
