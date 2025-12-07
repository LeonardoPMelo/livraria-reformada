# 📚 Livraria Sola Scriptura (Database Project)

![PostgreSQL](https://img.shields.io/badge/PostgreSQL-316192?style=for-the-badge&logo=postgresql&logoColor=white)
![Supabase](https://img.shields.io/badge/Supabase-181818?style=for-the-badge&logo=supabase&logoColor=white)
![Status](https://img.shields.io/badge/Status-Concluído-success?style=for-the-badge)

Este repositório contém o projeto completo de Modelagem e Implementação de Banco de Dados para a **Livraria Sola Scriptura**, desenvolvido como Avaliação Final da disciplina de Banco de Dados.

O projeto simula um e-commerce real de literatura reformada, com foco em integridade de dados, gestão de estoque (PCP) e relatórios gerenciais.

---

## 📋 Índice
1. [Cenário e Problema](#1-cenário-e-problema)
2. [Modelagem Conceitual](#2-modelagem-conceitual)
3. [Modelagem Lógica](#3-modelagem-lógica)
4. [Modelagem Física e SQL](#4-modelagem-física-e-sql)
5. [Dados e CRUD](#5-dados-e-crud)
6. [Relatórios Gerenciais](#6-relatórios-gerenciais)
7. [Sobre o Desenvolvedor](#-sobre-o-desenvolvedor)

---

## 1. Cenário e Problema

### 🏢 O Negócio
A **Sola Scriptura** é uma livraria online especializada em teologia reformada (puritanos e clássicos).

### ⚠️ O Problema
A gestão anterior baseada em planilhas gerava:
* **Furos de Estoque:** Vendas sem saldo físico real.
* **Dados Inconsistentes:** Dificuldade em gerenciar livros com múltiplos autores.
* **Falha Logística:** Cadastro único de endereço, impedindo entregas em locais alternativos.

### 🎯 A Solução
Um banco de dados relacional robusto que centraliza o catálogo, controla o estoque com precisão e fornece histórico detalhado de compras para fidelização de clientes.

---

## 2. Modelagem Conceitual

O Diagrama Entidade-Relacionamento (DER) mapeia as entidades principais (Editora, Autor, Livro, Cliente, Pedido) e suas interações.

**Destaques da Modelagem:**
* Resolução de relacionamentos **N:N** (Autores e Livros).
* Normalização de atributos multivalorados (Telefones).
* Separação de dados técnicos (Peso/ISBN) dos dados comerciais.

📄 **[Visualizar Diagrama Conceitual (PDF)](diagrama_conceitual.pdf)**

---

## 3. Modelagem Lógica

Refinamento do modelo aplicando as formas normais (3FN), definição de Chaves Primárias (PK) e Estrangeiras (FK).

**Decisões de Design:**
* Uso de tabelas associativas: `livro_autor` e `item_pedido`.
* Tipagem rigorosa: `DECIMAL` para valores monetários e `TIMESTAMP` para rastreio de pedidos.

📄 **[Visualizar Modelo Lógico (PDF)](logico.pdf)**

---

## 4. Modelagem Física e SQL

A implementação foi realizada no **PostgreSQL** (via plataforma Supabase). Os scripts incluem a criação completa da estrutura (DDL) e restrições de integridade.

* **Arquivo Principal:** Contém todo o código de criação das tabelas.
* **Documentação:** PDF explicativo da estrutura física.

📄 **[Acessar Script SQL Completo (.sql)](fisico.sql)**
📄 **[Visualizar Documentação Física (PDF)](modelo-fisico.pdf)**

---

## 5. Dados e CRUD

O banco não está vazio. Foi desenvolvido um algoritmo para popular as tabelas com dados realistas (Seed Data):

* **Volume:** +1.200 registros totais.
* **Qualidade:** Nomes, endereços e títulos de livros coerentes com a realidade brasileira e o nicho teológico.

### Operações CRUD
Demonstração prática de **C**reate, **R**ead, **U**pdate e **D**elete aplicados ao negócio.

📄 **[Ver Prints das Operações CRUD (PDF)](crud.pdf)**

---

## 6. Relatórios Gerenciais

Consultas SQL avançadas para tomada de decisão estratégica:

1.  **Curva A de Clientes:** Quem são os maiores compradores?
2.  **Logística:** Mapeamento de vendas por Estado (UF).
3.  **PCP (Estoque):** Produtos com nível crítico de reposição.
4.  **Financeiro:** Ticket médio e faturamento por categoria.

📄 **[Ver Relatórios e Consultas (PDF)](consulta.pdf)**

---

## 👨‍💻 Sobre o Desenvolvedor

**Leonardo Pessoa de Melo**
*Analista de PCP & Desenvolvedor de Software em Formação*

Minha trajetória une a disciplina industrial com a lógica da programação. Atuando há anos como Analista de PCP, trago para o desenvolvimento de software um olhar focado em processos, otimização e dados reais.

**Minha Jornada com a Fé e a Lógica**
Este projeto reflete minha história pessoal. Minha conversão em 2015 e o posterior estudo da teologia reformada me ensinaram a valorizar a verdade e a estrutura lógica — princípios que hoje aplico no código. A experiência prática na **Missão JUVEP** (Sertão da Paraíba, 2018) reforçou minha resiliência e capacidade de adaptação.

Atualmente, curso **Ciência de Dados (Univesp)**, **Desenvolvimento de Software (Fatec)** e **Matemática (Unicesumar)**, buscando sempre a excelência técnica.

---

### 🛠️ Tecnologias Utilizadas
* **Banco de Dados:** PostgreSQL 15
* **Plataforma Cloud:** Supabase
* **Modelagem:** Draw.io / Lucidchart
* **Linguagem Auxiliar:** Python (Geração de Dados)

---
*Projeto acadêmico - Fatec Franca/SP - 2025*
