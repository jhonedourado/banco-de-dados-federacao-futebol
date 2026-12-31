# ⚽ Banco de Dados - Federação de Futebol

Projeto desenvolvido na disciplina de **Banco de Dados I**, com o objetivo de modelar e implementar um banco de dados relacional para gerenciar uma federação de futebol, abrangendo clubes, atletas, uniformes, patrocínios, arbitragem, campeonatos e partidas.

## 📌 Visão Geral do Projeto

O desenvolvimento envolveu as etapas de modelagem de dados e implementação do banco de dados, partindo da representação conceitual e lógica até a construção do esquema relacional em SQL.

Foram utilizadas restrições de integridade, chaves primárias e estrangeiras, valores padrão e operações de manipulação e consulta de dados, buscando garantir a consistência e a organização das informações.

Além disso, foi implementada uma Stored Procedure para gerar a classificação de um campeonato, utilizando cursor e tabela temporária.

## 🗂️ Estrutura dos Arquivos

```text
.
├── schema_federacao.sql      # Criação do banco `federacao`, tabelas, PKs, FKs e defaults
├── dados_federacao.sql       # Inserção dos registros de exemplo
├── consultas_federacao.sql   # Consultas SQL
├── procedures_federacao.sql  # Procedure `gerar_classificacao(sigla, edicao)`
└── README.md
```

## 🚀 Como Executar

**1. Clone o repositório:**

```bash
git clone https://github.com/SEU-USUARIO/NOME-DO-REPOSITORIO.git
cd NOME-DO-REPOSITORIO
```

**2. Inicie o servidor MySQL** e abra o cliente de sua preferência (terminal MySQL, MySQL Workbench, DBeaver etc.).

**3. Execute os scripts na ordem abaixo:**

```bash
mysql -u SEU-USUARIO -p < schema_federacao.sql
mysql -u SEU-USUARIO -p < dados_federacao.sql
mysql -u SEU-USUARIO -p < consultas_federacao.sql
mysql -u SEU-USUARIO -p < procedures_federacao.sql
```

> **Observação:** Ao final de `procedures_federacao.sql`, há uma chamada de exemplo:
>
> ```sql
> CALL gerar_classificacao('BAIANO', 2026);
> ```

## 🛠️ Tecnologias

- **SGBD:** MySQL
- **Linguagem:** SQL (DDL, DML, DQL e Stored Procedures)
- **Modelagem Conceitual / Lógica:** realizada manualmente (no papel).

## 🎓 Contexto Acadêmico

- **Disciplina:** Banco de Dados I
- **Instituição:** Universidade Federal do Recôncavo da Bahia (UFRB)
- **Autor:** Jhone Dourado
