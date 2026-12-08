# Pré-requisitos

1. Python
2. Jupyter Notebook
3. ipykernel (caso deseje executar os códigos no VS Code)
4. Ter um Banco de Dados definido e executando no Postgres 

# Passo-a-passo

1. Acesse [https://github.com/Nycolas6002/conexao-bd/tree/main](https://github.com/Nycolas6002/conexao-bd/tree/main) e faça um fork do repositório no seu próprio GitHub
2. Use git e faça um clone local na sua máquina do repositório que você acabou de adicionar ao seu próprio GitHub
3. Abra o repositório em algum editor de código (Usarei VS Code)
4. Acesse a pasta “python”
5. Execute no terminal:
    
    Se estiver usando Linux / MacOS ou WSL:
    
    ```bash
    python3 -m venv venv
    source venv/bin/activate
    ```
    
    Se estiver usando Windows:
    
    ```markdown
    python -m venv venv
    venv\Scripts\activate
    ```
    
6. Verifique se o conteúdo do arquivo requirements.txt é:

```
txt
pandas
sqlalchemy
psycopg2-binary
panel
python-dotenv
nbconvert
matplotlib
psycopg[binary]
```

1. Execute

```bash
pip install -r requirements.txt
```

## Conectando com o BD

1. Crie um arquivo .env
    1. Insira as credenciais do seu BD
        
        DB_HOST=localhost 
        DB_NAME=fbd-conexao (nome do seu Banco)
        DB_USER=postgres
        DB_PASS=root (senha para acessar o Banco)
        
    2. Garanta que o “.env” esteja no arquivo **.gitignore**, para que seus dados e sua senha não sejam expostos ao subir no GitHub

<aside>
🔎

Estre trecho é responsável por usar as variáveis de ambiente que foram definidas e realizar a conexão direta com o BD

![estabelencendo conexão com psycopg2](assets/con.png)

estabelencendo conexão com psycopg2

![criando uma engine com sqlalchemy ](assets/cnx.png)

criando uma engine com sqlalchemy 

</aside>

## Executando

```bash
panel serve CRUD-(nome).ipynb --autoreload --show
```

```bash
panel serve CRUD-(nome).ipynb --autoreload --show

#Responsabilidades de cada integrante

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
```

