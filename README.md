# 📚 Sistema de Livraria Reformada - Sola Scriptura

Este repositório contém a documentação, modelagem e os scripts SQL para a **Livraria Sola Scriptura**, um sistema de banco de dados desenvolvido para um e-commerce especializado em literatura cristã reformada.

---

## 1. 🏢 Cenário

### 1.1 Descrição
A **Sola Scriptura** é uma livraria online focada na venda de obras clássicas da teologia reformada (puritanos, reformadores e contemporâneos), necessitando de um controle rigoroso de catálogo e estoque físico.

### 1.2 O Problema
A gestão anterior era feita em planilhas desconexas, gerando riscos críticos:
* **Furo de Estoque:** Vendas realizadas online sem saldo físico real no estoque.
* **Catálogo Confuso:** Dificuldade em gerenciar livros com múltiplos autores (coautorias) e diferenciar edições da mesma obra.
* **Logística:** Falta de dados precisos (peso/dimensões) para cálculo de frete e ausência de múltiplos endereços para entrega.

### 1.3 A Necessidade
O sistema visa centralizar a operação, garantindo integridade no controle de estoque, gestão eficiente de autores e editoras, e histórico detalhado de pedidos para análise de vendas.

---

## 🧩 2. Modelagem Conceitual

O Diagrama Entidade-Relacionamento (DER) foi desenvolvido para identificar as principais entidades do negócio (Editora, Autor, Livro, Cliente, Pedido) e seus relacionamentos.

**Destaques:**
* Resolução de relacionamentos N:N (Autores e Livros).
* Tratamento de atributos multivalorados (Telefones).
* Estruturação de endereço composto.

📄 **[Clique aqui para ver o Diagrama Conceitual (PDF)](diagrama_conceitual.pdf)**

---

## 🧱 3. Modelagem Lógica

Na etapa lógica, o diagrama foi refinado aplicando as regras de normalização (3FN), definindo chaves primárias (PK), chaves estrangeiras (FK) e tipos de dados.

**Principais Definições:**
* Tabelas associativas (`livro_autor`, `item_pedido`) explicitadas.
* Definição de tipagem (Decimal para preços, Varchar para textos).

📄 **[Clique aqui para ver o Modelo Lógico (PDF)](logico.pdf)**

---

## 🛠 4. Modelagem Física

A implementação foi realizada no SGBD **PostgreSQL (via Supabase)**. Os scripts incluem a criação de todas as tabelas, restrições de integridade e views para relatórios.

* **Banco de Dados:** PostgreSQL
* **Plataforma:** Supabase

📄 **[Clique aqui para ver a Documentação Física (PDF)](modelo-fisico.pdf)**
📄 **[Clique aqui para acessar o Script SQL Completo (.sql)](fisico.sql)**

---

## 📊 5. Dados (Seed Data)

O banco de dados foi populado com um script gerador de dados (Seed Data) contendo:
- **60+ Livros** reais do nicho reformado (Títulos e Autores reais).
- **100 Clientes** com nomes e endereços brasileiros realistas.
- **350 Pedidos** simulando um histórico de vendas consistente.
- Totalizando mais de **1.200 registros** para testes de carga.

---

## 🔄 6. CRUD

Demonstração prática das quatro operações fundamentais no banco de dados:
* **C**reate: Inserção de novos livros e clientes.
* **R**ead: Consultas de catálogo e estoque.
* **U**pdate: Atualização de preços e correções de cadastro.
* **D**elete: Remoção de itens de pedido e limpeza de dados.

📄 **[Clique aqui para ver os Prints das Operações CRUD (PDF)](crud.pdf)**

---

## 📈 7. Relatórios Gerenciais

O sistema fornece inteligência de negócios através de consultas SQL complexas (Joins, Agregações), respondendo a perguntas como:
1.  Quais são os clientes que mais gastam? (Curva A)
2.  Qual o faturamento por estado? (Logística)
3.  Quais livros estão com estoque crítico?
4.  Qual o ticket médio da livraria?

📄 **[Clique aqui para ver os Relatórios e Consultas (PDF)](consulta.pdf)**

---

## 👨‍💻 Sobre o Desenvolvedor

**Leonardo Pessoa de Melo**
*Analista de PCP & Desenvolvedor de Software em Formação*

Minha trajetória profissional é marcada pela busca por lógica, verdade e propósito. Atuando há anos como Analista de PCP na indústria, desenvolvi um perfil analítico focado em processos e otimização. Atualmente, estou em transição de carreira, cursando Ciência de Dados (Univesp), Desenvolvimento de Software Multiplataforma (Fatec) e Matemática (Unicesumar).

**Minha Jornada com a Fé e a Lógica**
A escolha do tema **"Sola Scriptura"** reflete minha história. Minha conversão ocorreu em 2015, conciliando minha formação técnica com o estudo das Escrituras e da teologia reformada. Em 2018, essa teoria se tornou prática quando participei do projeto missionário **Missão JUVEP** no sertão da Paraíba.

Hoje, aplico no código a mesma seriedade com que estudo a teologia: buscando estruturas sólidas, clareza lógica e soluções que tenham impacto real.

---
**Tecnologias:** SQL (PostgreSQL/Supabase), Draw.io, Python.
